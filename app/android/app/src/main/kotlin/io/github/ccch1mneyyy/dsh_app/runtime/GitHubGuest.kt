package io.github.ccch1mneyyy.dsh_app.runtime

import java.io.File
import java.nio.file.AtomicMoveNotSupportedException
import java.nio.file.Files
import java.nio.file.LinkOption.NOFOLLOW_LINKS
import java.nio.file.StandardCopyOption
import kotlin.io.path.readText

/**
 * The app's GitHub account, handed to the local engine's `git` and `gh`.
 *
 * DSH keeps its provider keys in `$DSH_HOME/.credentials.yaml`; these files sit in the same
 * app-private rootfs. Nothing here is logged. [clear] removes only what [configure] wrote, so a
 * person's own `~/.gitconfig` keeps its settings.
 */
object GitHubGuest {
    private const val HOSTS = ".config/gh/hosts.yml"
    private const val CREDENTIALS = ".git-credentials"
    private const val CONFIG = ".gitconfig"
    private const val MARKER = ".dsh-go-github"
    private const val BEGIN = "# dsh-go github begin"
    private const val END = "# dsh-go github end"

    private val TOKEN = Regex("^[A-Za-z0-9_]{1,255}$")
    private val LOGIN = Regex("^[A-Za-z0-9](?:[A-Za-z0-9-]{0,37}[A-Za-z0-9])?$")
    private val USER_LINE = Regex("(?m)^\\s+user:\\s*(\\S+)\\s*$")

    /** Writes `gh`'s host file, git's credential file and the managed `.gitconfig` block. */
    fun configure(rootfs: File, token: String, login: String, id: Int): Boolean {
        if (!TOKEN.matches(token) || !LOGIN.matches(login) || id <= 0) return false
        if (!rootfs.isDirectory) return false
        return try {
            val root = File(rootfs, "root")
            if (!root.isDirectory) return false
            // The marker goes first: if a later write fails, clear() can still remove the
            // partial files, and a rootfs we never wrote to keeps a person's own gh setup.
            if (!writeFile(rootfs, File(root, MARKER), "managed by dsh-go\n")) return false
            if (!writeFile(rootfs, File(root, HOSTS), hosts(token, login))) return false
            if (!writeFile(rootfs, File(root, CREDENTIALS), credentials(token))) return false
            writeConfig(rootfs, root, login, id)
        } catch (_: Exception) {
            false
        }
    }

    /** Removes the files and the `.gitconfig` block; leaves everything else alone. */
    fun clear(rootfs: File): Boolean {
        if (!rootfs.isDirectory) return false
        return try {
            val root = File(rootfs, "root")
            if (Files.isSymbolicLink(root.toPath())) return false
            if (!root.isDirectory) return true
            val marker = File(root, MARKER)
            if (!marker.isFile) return true
            var ok = deleteInside(rootfs, File(root, HOSTS))
            ok = deleteInside(rootfs, File(root, CREDENTIALS)) && ok
            ok = clearConfig(rootfs, root) && ok
            // Keep the marker after a failed step so a retry can finish the job.
            if (ok && marker.isFile && !marker.delete()) ok = false
            ok
        } catch (_: Exception) {
            false
        }
    }

    /**
     * What the engine holds right now, read back from the files it will use:
     * `{configured, login, complete}`. Nothing here leaves the phone.
     */
    fun status(rootfs: File): Map<String, Any?> {
        val root = File(rootfs, "root")
        if (!rootfs.isDirectory || !root.isDirectory) return mapOf("configured" to false)
        if (!Files.isRegularFile(File(root, MARKER).toPath(), NOFOLLOW_LINKS)) return mapOf("configured" to false)
        val login = try {
            val hosts = File(root, HOSTS).toPath()
            if (Files.isRegularFile(hosts, NOFOLLOW_LINKS)) {
                USER_LINE.find(hosts.readText())?.groupValues?.get(1)
            } else null
        } catch (_: Exception) {
            null
        }
        val credentials = try {
            val file = File(root, CREDENTIALS).toPath()
            Files.isRegularFile(file, NOFOLLOW_LINKS) && file.readText().contains("github.com")
        } catch (_: Exception) {
            false
        }
        return mapOf("configured" to true, "login" to login, "complete" to (login != null && credentials))
    }

    private fun hosts(token: String, login: String) =
        "github.com:\n    user: $login\n    oauth_token: $token\n    git_protocol: https\n"

    private fun credentials(token: String) = "https://x-access-token:$token@github.com\n"

    private fun writeConfig(rootfs: File, root: File, login: String, id: Int): Boolean {
        val target = File(root, CONFIG)
        if (Files.isSymbolicLink(target.toPath())) {
            // Replace the link, never the file it points at.
            if (!target.delete()) return false
        }
        val existing = if (target.isFile) target.readText() else ""
        val kept = withoutBlock(existing).trimEnd()
        val (hasName, hasEmail) = identity(kept)
        val block = buildString {
            append(BEGIN).append('\n')
            append("[credential \"https://github.com\"]\n")
            // An empty helper resets the list, so a cached credential from another helper cannot
            // win for GitHub; other hosts keep their own helpers.
            append("    helper =\n")
            append("    helper = store --file=/root/.git-credentials\n")
            if (!hasName || !hasEmail) {
                append("[user]\n")
                if (!hasName) append("    name = ").append(login).append('\n')
                if (!hasEmail) {
                    append("    email = ").append(id).append('+').append(login)
                        .append("@users.noreply.github.com\n")
                }
            }
            append(END).append('\n')
        }
        val text = if (kept.isEmpty()) block else "$kept\n\n$block"
        return writeFile(rootfs, target, text)
    }

    private fun clearConfig(rootfs: File, root: File): Boolean {
        val target = File(root, CONFIG)
        if (Files.isSymbolicLink(target.toPath())) {
            Files.delete(target.toPath())
            return true
        }
        if (!target.isFile) return true
        val existing = target.readText()
        val kept = withoutBlock(existing).trimEnd()
        if (kept == existing.trimEnd()) return true
        if (kept.isEmpty()) {
            if (!target.delete()) return false
            return true
        }
        return writeFile(rootfs, target, "$kept\n")
    }

    /** Drops our block (to the end if someone removed the end marker). */
    private fun withoutBlock(text: String): String {
        val out = StringBuilder()
        var skipping = false
        for (line in text.lineSequence()) {
            when {
                line.trim() == BEGIN -> skipping = true
                skipping && line.trim() == END -> skipping = false
                !skipping -> out.append(line).append('\n')
            }
        }
        return out.toString()
    }

    /** Whether the text outside our block already sets a git user name and email. */
    private fun identity(text: String): Pair<Boolean, Boolean> {
        var inUser = false
        var name = false
        var email = false
        for (raw in text.lineSequence()) {
            val line = raw.trim()
            if (line.startsWith("[") && line.endsWith("]")) {
                inUser = line.equals("[user]", ignoreCase = true)
                continue
            }
            if (!inUser || line.startsWith("#") || line.startsWith(";")) continue
            val key = line.substringBefore('=').trim()
            if (key.equals("name", ignoreCase = true)) name = true
            if (key.equals("email", ignoreCase = true)) email = true
        }
        return name to email
    }

    private fun writeFile(rootfs: File, target: File, text: String): Boolean {
        val dir = target.parentFile ?: return false
        if (!safeDirectories(rootfs, dir, create = true)) return false
        val tmp = File.createTempFile(".${target.name}.", ".tmp", dir)
        try {
            tmp.writeText(text, Charsets.UTF_8)
            tmp.setReadable(false, false)
            tmp.setWritable(false, false)
            tmp.setExecutable(false, false)
            tmp.setReadable(true, true)
            tmp.setWritable(true, true)
            try {
                Files.move(
                    tmp.toPath(), target.toPath(),
                    StandardCopyOption.REPLACE_EXISTING, StandardCopyOption.ATOMIC_MOVE,
                )
            } catch (_: AtomicMoveNotSupportedException) {
                Files.move(tmp.toPath(), target.toPath(), StandardCopyOption.REPLACE_EXISTING)
            }
            return true
        } finally {
            if (tmp.exists()) tmp.delete()
        }
    }

    private fun deleteInside(rootfs: File, target: File): Boolean {
        val dir = target.parentFile ?: return false
        if (!safeDirectories(rootfs, dir, create = false)) {
            // A missing directory has nothing to delete; a symlinked one is left untouched.
            return !Files.exists(dir.toPath(), NOFOLLOW_LINKS)
        }
        Files.deleteIfExists(target.toPath())
        return true
    }

    /**
     * True when every directory from [rootfs] to [dir] is a real directory. A symlink anywhere in
     * the path is refused: the agent runs as the same user and could otherwise point a write at
     * the phone's shared storage.
     */
    private fun safeDirectories(rootfs: File, dir: File, create: Boolean): Boolean {
        val root = rootfs.toPath().toAbsolutePath().normalize()
        val target = dir.toPath().toAbsolutePath().normalize()
        if (!target.startsWith(root)) return false
        var at = root
        var missing = false
        for (part in root.relativize(target)) {
            at = at.resolve(part)
            if (Files.isSymbolicLink(at)) return false
            if (!Files.exists(at, NOFOLLOW_LINKS)) {
                missing = true
                break
            }
            if (!Files.isDirectory(at, NOFOLLOW_LINKS)) return false
        }
        if (!missing) return true
        if (!create) return false
        Files.createDirectories(target)
        return true
    }
}

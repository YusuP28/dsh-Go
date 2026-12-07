package io.github.ccch1mneyyy.dsh_app.runtime

import java.io.File
import java.nio.file.Files
import java.nio.file.LinkOption.NOFOLLOW_LINKS
import java.nio.file.attribute.PosixFilePermission
import org.junit.Assert.*
import org.junit.Assume.assumeTrue
import org.junit.Rule
import org.junit.Test
import org.junit.rules.TemporaryFolder

class GitHubGuestTest {
    @get:Rule val fixture = TemporaryFolder()

    private val token = "gho_testtoken"
    private val login = "octocat"
    private val id = 583231

    private fun rootfs(): File = fixture.newFolder("rootfs").also { File(it, "root").mkdirs() }
    private fun file(root: File, path: String) = File(root, path)
    private fun text(root: File, path: String) = file(root, path).readText()

    @Test fun writesHostsCredentialsAndIdentity() {
        val root = rootfs()
        assertTrue(GitHubGuest.configure(root, token, login, id))

        assertTrue(text(root, "root/.config/gh/hosts.yml").contains("oauth_token: $token"))
        assertTrue(text(root, "root/.config/gh/hosts.yml").contains("user: $login"))
        assertEquals("https://x-access-token:$token@github.com\n", text(root, "root/.git-credentials"))
        val config = text(root, "root/.gitconfig")
        assertTrue(config.contains("helper = store --file=/root/.git-credentials"))
        assertTrue(config.contains("name = $login"))
        assertTrue(config.contains("email = $id+$login@users.noreply.github.com"))
        assertTrue(config.contains("# dsh-go github begin"))
        assertTrue(config.contains("# dsh-go github end"))
        assertTrue(file(root, "root/.dsh-go-github").isFile)

        val perms = try {
            Files.getPosixFilePermissions(file(root, "root/.git-credentials").toPath())
        } catch (_: UnsupportedOperationException) {
            null
        }
        if (perms != null) {
            assertEquals(
                setOf(PosixFilePermission.OWNER_READ, PosixFilePermission.OWNER_WRITE),
                perms,
            )
        }
    }

    @Test fun keepsAPersonsOwnIdentityAndOtherSettings() {
        val root = rootfs()
        val config = file(root, "root/.gitconfig")
        config.writeText(
            """
            [core]
                editor = vim
            [user]
                name = Me
                email = me@example.com
            """.trimIndent() + "\n",
        )
        assertTrue(GitHubGuest.configure(root, token, login, id))

        val after = config.readText()
        assertTrue(after.contains("editor = vim"))
        assertTrue(after.contains("name = Me"))
        assertTrue(after.contains("email = me@example.com"))
        assertFalse(after.contains("users.noreply.github.com"))
        assertTrue(after.contains("helper = store --file=/root/.git-credentials"))
    }

    @Test fun fillsOnlyTheMissingIdentityField() {
        val root = rootfs()
        val config = file(root, "root/.gitconfig")
        config.writeText("[user]\n    name = Me\n")
        assertTrue(GitHubGuest.configure(root, token, login, id))

        val after = config.readText()
        assertTrue(after.contains("name = Me"))
        assertFalse(after.contains("name = $login"))
        assertTrue(after.contains("email = $id+$login@users.noreply.github.com"))
    }

    @Test fun clearRemovesOnlyWhatConfigureWrote() {
        val root = rootfs()
        val config = file(root, "root/.gitconfig")
        config.writeText("[core]\n    editor = vim\n[user]\n    name = Me\n    email = me@example.com\n")
        assertTrue(GitHubGuest.configure(root, token, login, id))
        assertTrue(GitHubGuest.clear(root))

        assertFalse(file(root, "root/.config/gh/hosts.yml").exists())
        assertFalse(file(root, "root/.git-credentials").exists())
        val after = config.readText()
        assertTrue(after.contains("editor = vim"))
        assertTrue(after.contains("name = Me"))
        assertFalse(after.contains("dsh-go github"))
        assertFalse(after.contains("store --file"))
    }

    @Test fun clearDeletesAConfigThatOnlyHadOurBlock() {
        val root = rootfs()
        assertTrue(GitHubGuest.configure(root, token, login, id))
        assertTrue(GitHubGuest.clear(root))
        assertFalse(file(root, "root/.gitconfig").exists())
        assertFalse(file(root, "root/.dsh-go-github").exists())
    }

    @Test fun clearLeavesFilesItNeverWrote() {
        val root = rootfs()
        val credentials = file(root, "root/.git-credentials")
        credentials.writeText("https://someone:secret@github.com\n")
        val config = file(root, "root/.gitconfig")
        config.writeText("[user]\n    name = Me\n    email = me@example.com\n")

        assertTrue(GitHubGuest.clear(root))

        assertTrue(credentials.isFile)
        assertTrue(config.isFile)
        assertTrue(config.readText().contains("name = Me"))
    }

    @Test fun rejectsTokensLoginsAndIdsThatCannotBeWrittenSafely() {
        val root = rootfs()
        assertFalse(GitHubGuest.configure(root, "gho bad", login, id))
        assertFalse(GitHubGuest.configure(root, token, "octo cat", id))
        assertFalse(GitHubGuest.configure(root, token, login, 0))
        assertFalse(file(root, "root/.git-credentials").exists())
    }

    @Test fun refusesToWriteThroughADirectorySymlink() {
        val root = rootfs()
        val outside = fixture.newFolder("outside")
        try {
            Files.createSymbolicLink(file(root, "root/.config").toPath(), outside.toPath())
        } catch (_: UnsupportedOperationException) {
            assumeTrue("symlinks are not supported here", false)
        } catch (_: java.nio.file.FileSystemException) {
            assumeTrue("symlinks are not supported here", false)
        }

        assertFalse(GitHubGuest.configure(root, token, login, id))
        assertFalse(File(outside, "gh/hosts.yml").exists())
    }

    @Test fun refusesToUseASymlinkedHome() {
        val root = rootfs()
        val outside = fixture.newFolder("outside")
        val credentials = File(outside, ".git-credentials")
        credentials.writeText("keep\n")
        File(root, "root").delete()
        try {
            Files.createSymbolicLink(file(root, "root").toPath(), outside.toPath())
        } catch (_: UnsupportedOperationException) {
            assumeTrue("symlinks are not supported here", false)
        } catch (_: java.nio.file.FileSystemException) {
            assumeTrue("symlinks are not supported here", false)
        }

        assertFalse(GitHubGuest.configure(root, token, login, id))
        assertFalse(GitHubGuest.clear(root))
        assertTrue(credentials.isFile)
    }

    @Test fun statusReadsBackWhatTheEngineHolds() {
        val root = rootfs()
        assertFalse(GitHubGuest.status(root)["configured"] as Boolean)

        assertTrue(GitHubGuest.configure(root, token, login, id))
        val status = GitHubGuest.status(root)
        assertEquals(true, status["configured"])
        assertEquals(login, status["login"])
        assertEquals(true, status["complete"])

        // A missing credential file is an incomplete hand-off, not a silent success.
        file(root, "root/.git-credentials").delete()
        val partial = GitHubGuest.status(root)
        assertEquals(login, partial["login"])
        assertEquals(false, partial["complete"])

        assertTrue(GitHubGuest.clear(root))
        assertFalse(GitHubGuest.status(root)["configured"] as Boolean)
    }

    @Test fun clearDoesNotDeleteThroughADirectorySymlink() {
        val root = rootfs()
        assertTrue(GitHubGuest.configure(root, token, login, id))
        val outside = fixture.newFolder("outside")
        val hosts = File(outside, "gh/hosts.yml")
        val config = file(root, "root/.config")
        Files.move(
            file(root, "root/.config/gh").toPath(),
            File(outside, "gh").toPath(),
        )
        Files.delete(config.toPath())
        try {
            Files.createSymbolicLink(config.toPath(), outside.toPath())
        } catch (_: UnsupportedOperationException) {
            assumeTrue("symlinks are not supported here", false)
        } catch (_: java.nio.file.FileSystemException) {
            assumeTrue("symlinks are not supported here", false)
        }

        assertFalse(GitHubGuest.clear(root))
        assertTrue(Files.exists(hosts.toPath(), NOFOLLOW_LINKS))
        assertTrue(file(root, "root/.dsh-go-github").isFile)
    }
}

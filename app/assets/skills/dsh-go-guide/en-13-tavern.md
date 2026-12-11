# Tavern

<<<<<<< HEAD
The Tavern is the app's role-play area: import SillyTavern character cards and chat with a character or follow a story. Cards, chats and tavern settings live only on this phone, and it calls the model directly with the DeepSeek API key from Settings — no on-device runtime and no remote host needed.
=======
The Tavern is the app's role-play space: import SillyTavern character cards and chat or follow interactive stories. Cards, chats and settings live only on this phone, calling your chosen model endpoint directly — built-in **DeepSeek** or any custom OpenAI-compatible **Channel** — with no local runtime or remote host required.

If you have no DeepSeek API key set but already configured an OpenAI-compatible provider on the on-device engine, the Tavern imports and switches to it automatically so you don't set it up twice (remote hosts' providers are not imported automatically).
>>>>>>> upstream/main

## Getting in

<!-- nav: chatChats,modeKeyTooltip,tavernTitle -->
`Chats › Switch mode › Tavern`

<<<<<<< HEAD
Tap the **Switch mode** key at the top of the chat list and pick **Tavern** under **Mode**; Back returns to Work. Set **Open on launch** to Tavern and the app opens straight into it. Picking **Chat with characters** the first time you open the app skips installing, goes straight to the tavern and sets this for you.
=======
Tap **Switch mode** at the top of the chat list and pick **Tavern** under **Mode**; Back returns to Work. Set **Open on launch** to Tavern to open directly into it; choosing **Chat with characters** on first launch skips runtime installation and sets this automatically.
>>>>>>> upstream/main

## Importing

<!-- nav: tavernTitle,tavernImport -->
`Tavern › Import`

<<<<<<< HEAD
**From a file** works out what each file is: character cards (PNG, JSON, CHARX), lorebooks, presets, regex, quick replies and SillyTavern chat records. **From a link** takes a character page on a card site or a direct card-file link. With several files picked, each result is reported; a non-card file opens its import report listing what was noticed while importing.

**Import chats** takes SillyTavern .jsonl files, one or several at a time. Importing an ST theme lives under **Display** in **Tavern settings**.
=======
**From a file** auto-detects character cards (PNG, JSON, CHARX), lorebooks, presets, regex, quick replies, gameplay packs (`.dshpack`) and SillyTavern chats (`.jsonl`); **From a link** accepts card-site pages or direct card links. Non-card files open an import report; ST theme import lives under **Display** in **Tavern settings**.
>>>>>>> upstream/main

### Bringing a chat over from DeepSeek

<!-- nav: tavernTitle,tavernImport,tavernImportFromDeepSeek -->
`Tavern › Import › Bring over from DeepSeek`

<<<<<<< HEAD
A long chat that DeepSeek's own app won't continue can be carried over and continued here. Export all chats in DeepSeek's settings to get a ZIP, then either share that file to dsh-Go from a file manager, or tap **Bring over from DeepSeek** under **Import** in the tavern and pick it.

The list is sorted by length with the longest chat already ticked; the button at the bottom opens it, ready for your next line. Each chat becomes a character on the shelf, with the branches left by regenerating and editing kept; replies that were withdrawn or never finished stay, but are no longer sent to the model. A chat brought over before isn't copied again: tapping it opens it.

Continuing uses the model and key you set up in the tavern, billed by the API. A chat brought over asks for a larger context (at least 64K) and a longer reply limit. The model can't see what falls outside the context, so a very long chat keeps its first two messages (skipping withdrawn or unfinished replies) in the character's description, up to 4,000 characters of each.

## Shelf, chats and the character page

The **Shelf** opens with the chats you played most recently — tap **Continue** to pick one up — then the character grid, which can be searched, filtered by tag and sorted once the shelf is full enough.

**Chats** lists every chat, newest first, with **New group chat** at the top (it needs at least two characters on the shelf). Long-press a chat to delete it.

A character card opens its page with three tabs: **Chats** (swipe through the **Greeting**s and tap **Start**, or **Continue where you left off**), **Card** (the card's picture and definition), and **Setup** (its lorebooks, Live2D model and import report). **Edit character** changes only the fields it can edit; what it can't stays as it is when you save, and existing chats don't change.
=======
Long chats from DeepSeek's own app can continue here: export your history ZIP in DeepSeek settings, then share it to dsh-Go or pick it via **Bring over from DeepSeek**. The list sorts by length with the longest ticked; each chat becomes a shelf character keeping edit/regenerate branches (withdrawn or unfinished replies stay visible but aren't sent). Importing the same chat again opens it without duplicating.

Continuing uses your configured tavern model and key (billed by API), requests a larger context (at least 64K) and longer reply limit, and keeps the first two valid messages (up to 4,000 characters each) in the character description so early context isn't lost.

## Shelf, chats and the character page

- **Shelf**: recent chats at the top (tap **Continue**), followed by the character grid with search, tag filters and sorting.
- **Chats**: every conversation newest first, with **New group chat** at the top (requires at least two characters); long-press a chat to delete.
- Character page tabs: **Chats** (swipe **Greeting**s, tap **Start** or **Continue where you left off**), **Card** (portrait and definition) and **Setup** (lorebooks, Live2D model and import report). **Edit character** preserves uneditable card fields and leaves existing chats untouched.
>>>>>>> upstream/main

## Library

<!-- nav: tavernTitle,tavernSectionLibrary,tavernLorebooks -->
`Tavern › Library › Lorebooks`

<<<<<<< HEAD
The **Library** holds **Lorebooks**, **Presets**, **Regex**, the **Default persona** and **Quick replies**. Lorebooks, presets and regex can be imported from files, edited, and tested (which lorebook entries match, what a regex replaces). A lorebook set as global applies to every chat; a card's own lorebooks travel with the card. The **Default persona** is who you play in a chat; long-press to make one the default or delete it.

## Starting a chat

The story (stage and messages) fills the top of the chat page and the composer sits at the bottom. Long-press the send key to **Send as narration** or **Send without a reply**; **Write it for me** next to the composer has the model draft your line, and **Continue writing** lets the last reply go on. **Quick replies** and **Roll dice** sit above the composer: pick the dice and the result goes into the box, to send once you've checked it.

## Replies, branches and message actions

Swipe any character reply left or right for the **Previous reply** and **Next reply**; swiping past the last one equals **Regenerate**. Long-press a message to **Copy**, **Edit**, **Branch from here**, **Regenerate**, **Continue writing**, **Bookmark** it, **Hide from the model**, **Delete just this one** or **Delete this and everything after**, or **See what was sent**. Swiping to another alternative shows a note that you switched to another branch, with an undo.

The **Branches** page draws the story's forks: an indented row is another way out of the end of the row above. Tap a row to switch to it or name it; a branch the story isn't on can be deleted.
=======
The **Library** organizes story assets and extensions:

- **Lorebooks**, **Presets** and **Regex**: import, edit and run match/replacement tests; global lorebooks apply everywhere while card lorebooks travel with their card.
- **Default persona** and **Quick replies**: long-press to set default or delete.
- **Gameplay packs**: import `.dshpack` bundles (saved only on import; enable globally, per character or per chat to take effect).
- **Script library**: import SillyTavern helper script JSON files; enabled scripts run in order inside the full-page canvas.
- **Drafts**: start from a character page or file to revise a card with AI before applying changes to the live card.

## Starting a chat

Story and stage sit on top; the composer sits below. Long-press Send for **Send as narration** or **Send without a reply**; use **Write it for me** or **Continue writing** beside the composer, and **Quick replies** or **Roll dice** above it (dice results land in the box for review before sending).

## Replies, branches and message actions

Swipe any character reply left or right for **Previous reply** / **Next reply**; swiping past the last triggers **Regenerate**. Long-press a message to **Copy**, **Edit**, **Branch from here**, **Regenerate**, **Continue writing**, **Bookmark**, **Hide from the model**, **Delete just this one**, **Delete this and everything after** or **See what was sent**. Branch switches show an undo banner; **Branches** maps all forks so you can switch, rename or delete unused ones.
>>>>>>> upstream/main

## Stage

<!-- nav: tavernTitle,tavernStage -->
`Tavern › Stage`

<<<<<<< HEAD
The **Stage** key at the top right of the chat page opens a side panel with **This chat**, **State**, **Director** and **This turn**:

- **This chat**: the model, **Thinking**, persona, preset, lorebooks, layout and background picture in use; plus **Bookmarks**, **Branches**, **Search this chat**, **Export chat** and **Export as a storybook** (E-book (EPUB), Plain text (TXT) or Long image).
- **State**: what the card defines, as of the current message. This turn's changes are marked (like +5); tap one to see it whole or change it, and the change is kept on that message, so switching replies or branches takes it back. An older card without state lists its variables here.
- **Director**: with **Director runs on its own** on, it reads the story in the background every few turns, keeps **The director's notes** (hidden by default to avoid spoilers) and offers a few suggested replies; you can also **Ask the director now**. **Background log** shows every state change and director run, newest first, up to 100.
- **This turn**: exactly what this turn sent, with the full inspection.

## Group chats

**New group chat** asks **Who's in it**: members are ordered by the order you pick them, and the first one hosts — the story's shared state, director and secrets live on that card; the host need not be among the speakers. The chat shows who is speaking, and **Let them go on** keeps the scene moving; the roster and order are edited in **Group settings**.

## Layout and tavern settings

Each chat can pick its own layout under **This chat** on the **Stage**; the default lives in **Tavern settings**, grouped by purpose:
=======
Tap **Stage** at the top right of a chat to open four tabs:

- **This chat**: model, **Thinking**, persona, preset, lorebooks, layout and background picture; plus **Bookmarks**, **Branches**, **Search this chat**, **Export chat** and **Export as a storybook** (EPUB, TXT or long image).
- **State**: view or edit card state at the current message (turn changes are marked and roll back with branches); older cards list raw variables.
- **Director**: enable **Director runs on its own** for periodic **The director's notes** (hidden by default) and reply suggestions, or tap **Ask the director now**; **Background log** keeps up to 100 state and director runs.
- **This turn**: inspect the exact payload sent for the current turn.

## Group chats

**New group chat** lets you pick **Who's in it** in order: the first character hosts shared state, director and secrets (even if removed from the speaker list). Tap **Let them go on** to keep the scene moving, and edit roster or order in **Group settings**.

## Layout and tavern settings

Override per chat under **This chat** on the **Stage**, or set defaults in **Tavern settings**:
>>>>>>> upstream/main

<!-- nav: tavernTitle,tavernSectionMe,tavernSettings -->
`Tavern › Me › Tavern settings`

<<<<<<< HEAD
- **Model & connection**: the main model, **Flash** or **V4 Pro**, **Thinking** on or off, and the **DeepSeek API key** (the same key as the chat screen; the page points you to fill it in when missing).
- **Generation**: the default preset's **Reply limit** and **Temperature**; a chat that brought its own preset keeps it.
- **Display**: **Layout** (**Bubbles**, **Novel**, **Visual novel**), **Text size**, **Colours**, whether to **Use the card's own look**, **Import an ST theme**, and the switches for HTML panels and the whole-story canvas.
- **Safety**: **No card scripts in those pages** and **Keep those pages offline**, both off by default.
- **Data**: **Back up the whole tavern**, **Restore from a backup**, **Usage** and **Storage**.
- **You**: the **Default persona** and **Quick replies**.

**Open on launch** also sits under **Me** on the tavern's home, deciding whether the app opens straight into the tavern.

## Backup and data

Cards, chats, lorebooks, presets, personas, settings and Live2D models live only on this phone. Under **Data** in **Tavern settings** you can **Back up the whole tavern** (one zip) and **Restore from a backup**; **Storage** breaks the space down by cards, chats, presets and so on. Back up before changing phones, resetting or uninstalling. **Usage** shows the tokens each chat used, cache hits included.

## Things to know

- The tavern talks to DeepSeek directly, not through the on-device engine or a remote host; the key comes from Settings and is shared with the chat screen.
- The tavern doesn't review card or model content; HTML and scripts a card carries run inside its messages. Turn on **No card scripts in those pages** and **Keep those pages offline** under **Safety** to stop them.
- Deleting a character deletes its chats too, after a confirmation; it can't be undone.
- Longer stories cost more: a longer context remembers more and uses more tokens each turn.
=======
- **Model & connection**: choose **Channel** (built-in **DeepSeek**, or **Add a channel** for any OpenAI-compatible Base URL, key and model), main model (**Flash** or **V4 Pro** on DeepSeek), **Thinking**, **Helper model** (for side characters/director), and **DeepSeek API key** when on DeepSeek (shared with Settings).
- **Generation**: set the default preset's **Context limit**, **Reply limit**, **Temperature** and **Per-turn cost reminder** (card-bundled presets take precedence).
- **Tools**: toggle **Let characters roll dice** and **Let characters keep notes** (**Keeping notes**: **Ask me first** or **Automatically**; active only on DeepSeek with thinking off, and cards can override).
- **Display**: **Layout** (**Bubbles**, **Novel**, **Visual novel**), **Text size**, **Colours**, **Use the card's own look**, **Import an ST theme**, plus HTML panel and whole-story canvas switches.
- **Safety**: **No card scripts in those pages** and **Keep those pages offline** (both off by default).
- **Data**: **Back up the whole tavern**, **Restore from a backup**, **Usage** and **Storage**.
- **You**: **Default persona** and **Quick replies**. **Open on launch** sits at the bottom of **Me**.

## Backup and data

Cards, chats, lorebooks, presets, personas, settings and Live2D models live only on this phone. Before switching phones, resetting or uninstalling, use **Back up the whole tavern** (ZIP) under **Data** so you can **Restore from a backup**. **Storage** breaks down space by category, and **Usage** tracks tokens and cache hits per chat.

## Things to know

- The Tavern calls your chosen model endpoint directly (DeepSeek or a custom OpenAI-compatible channel), bypassing the local engine and remote hosts.
- The Tavern does not review card or model content; card HTML and scripts run inside messages unless restricted under **Safety**.
- Deleting a character permanently deletes all of its chats after confirmation.
- Longer contexts spend more tokens per turn; set a **Per-turn cost reminder** under **Generation** if needed.
>>>>>>> upstream/main

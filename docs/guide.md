# Guide

What Float can do, one part at a time. Every choice named here is in Settings, and the search field there finds it by name.

- [The island](#the-island)
- [The bar](#the-bar)
- [Agents and AI limits](#agents-and-ai-limits)
- [Start and search](#start-and-search)
- [Your day](#your-day)
- [Clipboard](#clipboard)
- [Quick settings](#quick-settings)
- [Windows and Alt+Tab](#windows-and-alttab)
- [Keyboard](#keyboard)
- [Look and motion](#look-and-motion)
- [Files Float keeps](#files-float-keeps)
- [What goes online](#what-goes-online)

## The island

The first time Float runs on a PC, the island comes down, says hello, and asks for a look and three habits. Updates and reinstalls keep your settings and do not ask again.

At rest, the island is a slim lip at the top of the main screen. It comes out for what is going on:

| What happens | What you see |
| --- | --- |
| A song starts | Cover, title and artist, then the cover and a live sound wave |
| A timer runs | A ring and the time left |
| Volume or brightness changes | A level, in place of the Windows bubble |
| An agent asks for permission | The command, with Allow and Deny |
| An agent works while you are elsewhere | Its icon and project, or the icons and a count when there are several |
| An agent finishes or gets stuck | Its icon and its last words |
| A notification arrives | Icon, title and text, with a button to open it |
| Power, network, sound output, drives, downloads | One short line |
| Something uses the microphone or camera | An orange or green dot |

If several things happen at once, they take turns. While the island is on, the bar shows no messages of its own, so nothing appears twice. Windows' own pop-ups stay out of sight meanwhile, and every notification is still in the Windows notification centre. Calls, alarms and reminders keep the pop-up of Windows, because you need its buttons.

Point at the lip to open the island. It closes when you leave. Its tabs are:

- **Home:** the song or the clock, your day, your agents and your AI limits
- **Ask:** a question to Claude or Codex
- **Timers:** focus, break and deep work
- **Agents:** requests and everything that is running

To move **Agents** or **AI limits** from the bar into the island, open Settings and drag the piece onto the island. Drag it back the same way.

If a window is under the island, music, timers and working agents shrink to a coloured line on the lip, with one segment for each working agent. The island hides in full-screen apps.

To turn the island off, right-click the bar and choose **Turn off the island**, or use the first switch in **Settings > Island**. The bar then shows volume, brightness and messages itself.

The gear in the open island opens Settings. **Settings > Island** changes the theme, shape, corners, width, what it shows at rest, how it opens, what it holds and what brings it out.

## The bar

The bar is a row of panes. To change it, right-click the bar, choose **Settings**, and drag pieces where you want them. On the **Bar** page, click between two pieces to cut a pane, or between two panes to join them.

| Kind | Pieces |
| --- | --- |
| Everyday | Start, Apps, Clock, Controls, Music, Weather, Greeting |
| Computer | Processor, Memory, Graphics card, Disk, Network |
| Agents | Agents, AI limits, Ask |
| Windows | Virtual desktops, Show desktop, Keyboard language, Hidden icons, Recycle bin, Device batteries |
| Extras | Screen time, GitHub, Wallpapers |

- It can sit at the bottom, the top, or upright at the left and right edges.
- It can always show, hide by itself, or hide only when a window reaches it.
- Each screen can have its own layout, look and pinned apps.
- When room runs out, apps shrink first, then the least important pieces leave.

**Apps** can be pinned, reordered and dragged off to unpin. Right-click one for recent files, tasks, administrator mode, its own icon, or to end it. Unread counts and progress appear on the icons. Browser profiles can be kept apart.

**Hidden icons** shows the background icons other programs normally put next to the Windows clock.

Rest the pointer on anything in the bar and a small label says what it is and how it is doing: the name of an app, the battery with its charge, the network with its signal, the song, the date. It waits as long as labels in Windows do.

The network icon shows what Windows reports at that moment: connecting, connected, connected without internet, sign-in needed, no network, or Wi-Fi off.

## Agents and AI limits

### Connect an agent

Open **Settings > Agents and limits** and click an agent under **Connected agents**. Float adds its own hook to that agent's settings, and a second click takes it out. Codex asks you to trust new hooks: type `/hooks` in it once.

Supported agents are Claude, Codex, Copilot, Gemini, Cursor, Grok, Qwen and opencode. Not all of them let another program answer a request. Where that isn't possible, Float tells you that the agent is waiting.

### Several agents at once

The small island counts the agents that work away from you. An agent in its own desktop app, or in VS Code or Cursor, is left out while that window is in front, because you can see it there. Windows can't tell Float which terminal tab you are reading, so agents in a terminal always count. An agent that has sent nothing for 20 minutes is left out until it does something again.

As soon as one waits for you, it takes the place of the working ones. The open island lists those first, then the ones that stopped, work and are done. When there are more than fit, the last row sums up the rest. The **Agents** tab has a row for each of the first five.

### AI limits

Codex limits come from its own logs, and Claude limits from its desktop app. If you use Claude Code, press **Listen in** to read them from its status line. A status line you already have keeps working.

Each plan shows the session and the week. Float warns you when one is nearly used up and tells you when it is back.

Other services can be added with a JSON file or an `https` address:

```json
[
  { "name": "Budget", "windows": [{ "label": "Tokens", "used": 40, "of": 200, "resets_at": "2027-01-03" }] },
  { "name": "API", "balance": 12.4, "currency": "USD" }
]
```

### Ask

Choose who you ask in **Settings > Agents and limits > Ask**. Each one is its own switch:

| Choice | What happens |
| --- | --- |
| Claude app, Codex app | The app opens with your question filled in, and you press send there |
| Claude Code, Codex CLI | The answer appears in Float. Sign in once by running `claude` or `codex` in a terminal |

The apps are on to begin with. Claude Code sends its words as it writes, and the Codex CLI sends its answer in one piece. Neither gets any tools when Float asks.

## Start and search

Press <kbd>Win</kbd> and type. Search finds apps, settings, files, games, Windows tools and open windows, and puts what you use most first. It also understands:

- sums, such as `12*(3+4)`
- units and dates
- short commands: `lock`, `sleep`, `restart`, `off`, `dark`, `mute`, `colour`, `shot`, `kept`, `settings`, `focus`, `bin`

Start holds pins, folders, recent files and all apps. The power button at the bottom opens a card with **Lock**, **Sign out**, **Sleep**, **Hibernate**, **Restart** and **Shut down**. One click does it, and the arrow keys and <kbd>Enter</kbd> work too. Hibernate is there when Windows has it switched on. If you prefer the Windows Start menu, switch **Start opens** to **Windows' own**.

## Your day

The clock opens your week, which unfolds to a month, with events, timers, to-dos, copied things and notifications. New entries are written in plain words:

| You type | You get |
| --- | --- |
| `lunch tomorrow 13:00` | An event |
| `standup 9:00-9:15` | An event with a length |
| `10 min tea` | A timer |
| `buy stamps` | A to-do |

Private `.ics` calendars can be added by address or file. An event with a meeting link gets a **Join** button. Persian, Islamic, Hebrew, Chinese, Korean and Vietnamese dates can stand beside your own.

## Clipboard

<kbd>Win</kbd>+<kbd>V</kbd> opens what you copied: text, links, pictures, files and colours. You can search it, pin things, show a QR code, or copy the text out of a picture. Login codes from notifications are picked out for you. Screenshots wait there, ready to draw on.

## Quick settings

Nineteen tiles, of which you choose and order your own: sound, Wi-Fi, Bluetooth, dark mode, power, screenshot, colour picker and more. Pages fold out for networks, devices, the volume of each app, outputs and power. External screens that support it get their own brightness slider.

A few tiles open the matching Windows page, because Windows offers no way to switch them directly.

## Windows and Alt+Tab

Point at an app for live previews. Rest on one to see the window in place, or drag it to move the window. In <kbd>Alt</kbd>+<kbd>Tab</kbd>, type to narrow the windows, use the arrows or numbers to pick, and press <kbd>Delete</kbd> to close one.

## Keyboard

| Keys | Action |
| --- | --- |
| <kbd>Win</kbd> or <kbd>Ctrl</kbd>+<kbd>Esc</kbd> | Start |
| <kbd>Win</kbd>+<kbd>1</kbd> to <kbd>9</kbd> | Open or switch to that app |
| <kbd>Win</kbd>+<kbd>A</kbd> | Quick settings |
| <kbd>Win</kbd>+<kbd>N</kbd> | Your day |
| <kbd>Win</kbd>+<kbd>V</kbd> | Clipboard |
| <kbd>Win</kbd>+<kbd>Ctrl</kbd>+<kbd>V</kbd> | Sound |
| <kbd>Win</kbd>+<kbd>X</kbd> | Tools |
| <kbd>Win</kbd>+<kbd>B</kbd> | Walk the bar with the arrow keys |
| <kbd>Alt</kbd>+<kbd>Tab</kbd> | Switch windows |
| <kbd>Alt</kbd>+the key above <kbd>Tab</kbd> | Switch windows of the same app |

Each stop on the bar has a name for screen readers.

## Look and motion

- **Surface:** Graphite, Wallpaper, Paper, Live or Mist. Live blurs what is really behind the glass.
- **Accent:** follows your wallpaper or the cover of the song, or a colour you pick.
- **Shape:** corners, height, gaps, distance from the edge, shadow, border and tint.
- **Motion:** three speeds, or off. Float also stays still while Windows saves energy, if you want it to.
- **Reading:** font, size and strong contrast.
- **Language:** English, German, Spanish, French, Portuguese, Hindi, Japanese, Chinese, Arabic and Hebrew, with the layout mirrored for the last two. The island's newest words are still in English only. Lines written as `English|yours` in `~/.float/words.txt` add or replace words.

## Files Float keeps

Everything is in `~/.float`:

| File | Holds |
| --- | --- |
| `float.json` | Settings, layout, pins, timers, events, to-dos and screen time |
| `screen-<n>.json` | A second screen's own choices |
| `kept.bin` | Clipboard history, encrypted for your Windows account |
| `kept/` | Copied pictures and screenshots |
| `icons/` | Icons of services |
| `stopped.txt` | What went wrong, if Float stopped by itself |

**Settings > About Float** saves a copy of your settings to Documents and reads it back.

## What goes online

| Feature | Address | When |
| --- | --- | --- |
| Weather and air quality | `open-meteo.com` | When you have typed a town |
| Words of the song | `lrclib.net` | When switched on |
| GitHub squares | `github.com` | When you have typed a user name |
| Calendars and other limits | The address you typed | When you have typed one |
| Ask | Your own Claude or Codex, which Float hands the question to | When you send one |
| Web search | The search engine you chose, in your browser | When you pick a web result |
| Icons of services | The service's own website | When its app isn't installed |
| New versions | `api.github.com`, `github.com` | Every six hours |

New versions are checked against the checksums published with them, and are run once before they go in.

## Updates

Float keeps itself up to date without asking. A new version is fetched quietly and goes in the next time Float starts, or while you are away from the PC. Your settings stay. If it does not start, the version before it comes back.

**Settings > About Float** shows your version and what is new. **Check now** asks GitHub right away. When a new version is found, Float fetches it, and it goes in when you next restart the PC or Float. **Update now** does it at once, which takes a few seconds. There you can also switch off **Keep Float up to date by itself**, and Float then only tells you once that a version is out. Without **Look for new versions**, it does not ask at all.

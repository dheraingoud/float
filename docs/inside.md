# Inside Float

Float is one Windows program written in [Blood](https://github.com/anomalyco/blood). It talks to Win32 and COM directly and draws every pixel itself. The code is in `src/`.

## The parts

| Part | Files | Job |
| --- | --- | --- |
| Program | `main`, `install`, `updates` | The message loop, starting, installing, new versions |
| App | `app`, `pieces`, `hands`, `studio`, `prefs`, `layout` | State, pieces, keyboard walking, Settings, layout |
| Island | `island`, `isles`, `hello`, `glyphs` | Its states, motion, tabs, columns, signs and first greeting |
| Cards | `sheet`, `cards`, `crew`, `daily`, `gauges`, `start`, `quick` | Whatever opens above the bar |
| Drawing | `paint`, `text`, `surface`, `frost`, `glass` | Shapes, glyphs, layered windows, live blur, window previews |
| Windows | `win`, `shell`, `desk`, `dock`, `tray`, `porter`, `radios`, `mixer` | Win32, COM, open windows, the taskbar, background icons, devices |
| Agents | `apps`, `plug`, `hook`, `pipe`, `world`, `limits`, `asker` | Hooks, requests and answers, plans, questions |
| Calls from Windows | `keys`, `board`, `wire` | The functions Windows calls for a key, a tray icon or a network change, and the threads that wait for them |

## How it runs

One thread owns the windows and all state. Slow work has threads of its own: icons, media, the agents' pipe, questions, and two queues for files and network. They send results back as messages.

The loop sleeps until Windows has something to say. It draws only while something moves or changes, and waits for the screen between frames.

- **Drawing.** A shape is a distance function, blended into a premultiplied bitmap. Each glyph is rasterised once and kept. `UpdateLayeredWindow` puts the bitmap on screen.
- **Live glass.** One window behind Float's own holds blurred panes, drawn by the Windows compositor on the graphics card.
- **Icons.** Windows keeps a 256-pixel copy of every icon it hands out for as long as a program lives. So a second `float.exe` fetches them, passes the finished pixels back through a pipe, and leaves a few seconds later.
- **Readings.** Processor, memory, disk and graphics figures come straight from the system calls that count them, without the performance counter library and its tables. The graphics card can take 100 ms to answer, so it is asked on another thread.
- **Network.** The Wi-Fi card reports its own state, and Windows reports whether the internet answers. Windows calls Float when either changes.
- **Motion.** Every size and position is a spring. A new target keeps the current speed, so any movement can be turned around halfway.
- **The island.** What is on show small travels to its place in the open card. Its content is laid out once at its final place and scaled as one picture, and its window keeps one size while it moves, so nothing trembles. Words change through a short blur.

## Agents

`float hook <agent> <event>` runs as the agent's hook. It turns the event into one JSON note and sends it through a local named pipe. For a permission request it waits for one byte back: allow, deny, or leave it to the agent. No answer means the agent asks in its own window.

## Keeping Windows safe

- The Windows taskbar is hidden while Float runs, and its earlier state is written to disk. Float takes it whenever it appears, also when Windows starts it after Float or starts it again. If something shows it, a window event hides it at once.
- A guard process waits for Float to end. If Float stops by itself, the guard gives the taskbar back and starts Float again.
- `float restore` does the same by hand.
- The keyboard hook sits in `float.exe` itself and only decides who gets a key. If a modifier key gets stuck, it is released with the next key press.

## Build and test

```powershell
blood check
```

```powershell
blood test
```

```powershell
blood build float.main --opt z --lto full -o float.exe
```

`float.exe beside` runs a trial copy that leaves the Windows taskbar and the keyboard alone.

GitHub does the same for every push and pull request, in `.github/workflows/check.yml`, and keeps the finished `float.exe` with each run.

## Publish a release

Commits to `main` reach nobody by themselves, so work can land there every day. Write what people will notice under `## Next` in `CHANGELOG.md`. When it is worth a version, run:

```powershell
.\publish.ps1
```

It raises the version, turns `## Next` into its notes, runs the tests and the build, commits, tags and pushes. Then GitHub tests and builds again, starts the finished file, and publishes `float.exe`, its checksum and a proof that it was built from this source.

`.\publish.ps1` makes a small version such as 0.1.2. People get it without a message. `.\publish.ps1 minor` makes a version such as 0.2.0, which Float mentions once after it went in. To take a version back, publish a higher one.

To check a downloaded file:

```powershell
gh attestation verify float.exe -R dheraingoud/float
```

## How Float updates itself

1. A minute after it starts, and every six hours, Float asks GitHub for the newest version.
2. It fetches the file, compares it with the published checksum, and runs it once to see that it works on this PC. Then it waits in `~/.float/update`.
3. It goes in when Float next starts, or when nobody has touched the PC for 15 minutes and no music, timer, agent or full-screen app is running.
4. The old program is renamed, not overwritten, and watches the new one for 20 seconds. If the new one stops with an error, the old one takes its place again and that version is not tried again.

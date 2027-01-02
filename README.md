<p align="center">
  <img src="logo/float.svg" width="72" alt="Float's mark: an orange sun resting on two teal waves">
</p>

<h1 align="center">Float</h1>

<p align="center">
  <b>Your taskbar, off the ground.</b><br>
  A glass bar and a living island for Windows 11, written entirely in <a href="https://github.com/anomalyco/blood">Blood</a>.
</p>

<p align="center">
  <a href="https://github.com/dheraingoud/float/releases/latest/download/float.exe">Download</a> &nbsp;&nbsp;
  <a href="docs/guide.md">Guide</a> &nbsp;&nbsp;
  <a href="docs/inside.md">Inside Float</a>
</p>

## Light on purpose

| | |
| --- | --- |
| **2 MB** | the whole program, in one file |
| **Under 2%** | of one processor core at rest |
| **22 MB** | of memory |
| **2 to 7 ms** | to draw a frame of the opening island, so it keeps up with a 60 Hz screen |

There is no browser engine and no UI framework. Float draws its own pixels, and stops drawing when nothing changes. App icons are fetched by a helper that closes itself, so the memory they need goes with it. These numbers were measured on the laptop it was built on.

## What you get

- **An island** at the top of the screen for music, timers, volume, notifications and your coding agents. Point at it and it opens. Don't want it? Turn it off with a right-click on the bar.
- **Allow and Deny** for agents such as Claude and Codex, right where you are working.
- **Ask** from the island. Your question opens in the Claude or Codex app, or Claude Code and the Codex CLI answer right there.
- **AI limits** that show what is left of each plan and warn you before it runs out.
- **A bar you build yourself** from 24 pieces, on any edge and every screen.
- **Start and search** for apps, files, settings, sums and units.
- **Your day** in one card: calendar, to-dos, timers, clipboard and notifications.
- **Quick settings** and an **Alt+Tab** with live windows.

## Install

Download [`float.exe`](https://github.com/dheraingoud/float/releases/latest/download/float.exe) and open it. That one file is all of Float.

The first time, the island comes down and helps you set it up, and offers to install Float. You can also do that later in **Settings > About Float**. Updates keep your settings.

It needs Windows 11 (x86-64) and no administrator rights.

Float isn't code-signed yet, so Windows or your antivirus may warn about a file it has not seen before. You don't have to take our word for it: GitHub builds every release from this source, and this checks that your file is the one it built:

```powershell
gh attestation verify float.exe -R dheraingoud/float
```

To get the Windows taskbar back, right-click the bar and choose **Quit Float**. If Float ever stops by itself, a small guard gives the taskbar back. To remove Float, use **Installed apps** in Windows.

## First steps

| Do this | To get this |
| --- | --- |
| Point at the top middle of the screen | The island |
| Right-click the bar, then **Settings** | Every choice, with search |
| Drag a piece while Settings is open | A bar in your own order |
| <kbd>Win</kbd> | Start and search |
| <kbd>Win</kbd>+<kbd>N</kbd>, <kbd>A</kbd> or <kbd>V</kbd> | Your day, quick settings or clipboard |

To connect an agent, open **Settings > Agents and limits** and click it.

## Privacy

There is no account and no telemetry. Your settings, clipboard and screen time stay on your PC, and copied items are encrypted for your Windows account. Float goes online only for features you use, and the [guide](docs/guide.md#what-goes-online) lists every address.

## Build it yourself

You need [Blood](https://github.com/anomalyco/blood) 0.0.30 or newer.

```powershell
git clone https://github.com/dheraingoud/float
cd float
.\release.ps1
```

The finished program is in `dist`.

## License

[MIT](LICENSE)

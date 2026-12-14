<p align="center"><img src="docs/skar-icon.png" width="128" alt="SKAR"></p>

<h1 align="center">SKAR</h1>

<p align="center">An email client built on Mozilla Thunderbird for people who live in their inbox:<br>
it shows what needs you, what you're waiting on, and what's just for your information.</p>

---

## What SKAR adds to Thunderbird

**An inbox that knows what needs you**
- Every conversation is marked **Action required**, **Waiting on reply** or **FYI**, based on what was actually asked, promised or delivered in the thread.
- Hover over the status to see why: who asked, what they asked, and which rule decided it.
- Change any status by hand; SKAR remembers your correction.

**WhatsApp beside your mail**
- WhatsApp Web in its own workspace, with separate tabs for more than one account.
- Notifications that show the sender and the message.

**Faster, smarter search**
- Search like Outlook: `from:`, `to:`, `cc:`, attachments and date ranges, with suggestions as you type.
- Recent conversations come first; older results load when you ask for them.
- Search tabs are named after the person or words you searched for.

**Writing**
- Autocorrect that learns from your own mail: it leaves names, abbreviations and words you use alone, and fixes Caps Lock slips.
- Scheduled messages are dated when they're actually sent, not when you wrote them.

**Reading**
- Foreign-language mail translated into your language, paragraph by paragraph, on your own computer.
- Preview Word and Excel attachments without leaving the app.
- Dark mode for message content.

## Your data stays yours

- Your mail, contacts and settings stay in your Thunderbird profile on your computer.
- SKAR's corrections and reminders are kept in the same profile, on your computer.
- Translation runs on your computer.
- Optional AI summaries use Google Gemini **only if you add your own API key**; when you do, the text of the messages being summarised is sent to Google.
- WhatsApp is WhatsApp Web, loaded from WhatsApp's own site.

## Getting SKAR

Ready-made Windows installers will be published on the [Releases](../../releases) page.
Until then, SKAR can be built from source: see [BUILDING.md](BUILDING.md).

SKAR shares Thunderbird's profile folder, so if you already use Thunderbird it will find your accounts.
Back up your profile before trying it.

## How this repository works

SKAR is a set of changes on top of the Thunderbird and Firefox source code:

| Folder | What it holds |
|---|---|
| `patches/thunderbird.patch` | SKAR's changes to Thunderbird (features, branding, icons) |
| `patches/firefox.patch` | Small changes to the Firefox platform that SKAR needs |
| `patches/UPSTREAM.txt` | The exact Thunderbird and Firefox versions the patches apply to |
| `build/mozconfig` | Build settings |
| `tools/` | Scripts to refresh the patches from a working copy |

## Credits and licence

SKAR is based on [Mozilla Thunderbird](https://www.thunderbird.net/) and the Firefox platform, and is distributed under the
[Mozilla Public License 2.0](LICENSE), like Thunderbird itself.

SKAR is an independent project. It is not made or endorsed by Mozilla or MZLA Technologies.
"Thunderbird" and "Firefox" are trademarks of the Mozilla Foundation.

Also included: [docx-preview](https://github.com/VolodymyrBaydalka/docxjs) (Apache 2.0),
[JSZip](https://stuk.github.io/jszip/) (MIT), [SheetJS](https://sheetjs.com/) (Apache 2.0),
and the [Poppins](https://fonts.google.com/specimen/Poppins) typeface for the logo wordmark (SIL Open Font License).

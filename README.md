# Daily Diary

A locked diary for four years, for blind and sighted people. Works with Linda, Orca, the keyboard and the mouse. For Linux and Sona.

- One page for every day for four years (1,461 pages), from January 1, 2027 to December 31, 2030. You can add four more years.
- The date and a famous quote of the day at the top of every page. No quote comes twice within a year.
- A voice says "Welcome to your Diary" when you open it.
- A daily reminder goes across the top of the screen, with a chime, and is spoken. It stays quiet if you already wrote that day.
- Locked with your password (AES-256). A recovery code opens it if you forget the password. Without one of the two, nobody can open it.
- A Library: every page you write on goes there by itself, on a shelf for its month, with a search.
- A Reading Log for books: title, author, when you started and finished, and what you thought.
- Extra pages for notes, contacts and birthdays.
- Birthdays show on their diary page and go into [Talking Calendar](https://github.com/sona-groop/talking-calendar), which reminds you.

Press F1 in the program for all the keys.

## Install

With Nix: `nix-build`, then `result/bin/daily-diary`. Or `nix profile install -f .`

## What is private

The pages, notes, contacts, birthdays and reading log are locked in `~/.local/share/DailyDiary/diary.json`. Birthdays you send to Talking Calendar can be read there without the diary password. The settings file only holds choices and the last date you wrote.

## Tests

`python3 tests/test_core.py` (runs in every build) and `tests/window_check.sh result/bin/daily-diary` (a hidden screen with its own folders, sound and speech).

## Credits

The voice is Piper's Kristin voice, made from LibriVox recordings (public domain). The chime was made for this program (`tools/make_sounds.py`). Most of the quotes come from Sona Daily Wisdom.

## License

Copyright (C) 2026 Carol and Josh (jhdrummer3). GNU Affero General Public License, version 3 or later. See LICENSE.

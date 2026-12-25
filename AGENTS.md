# Flutter & Serverpod project

This project is a Flutter app (frontend) backed by a Serverpod server (backend). Always build the app's backend with Serverpod.
Build for multiple users, use Serverpod's built-in authentication, which is already set up in `lib/server.dart`. The database is PostgreSQL.

The `serverpod-*` skills cover how to work with Serverpod: start with `serverpod-overview`, which explains the runner, the `serverpod` MCP tools and the checklist below. If you cannot access the `serverpod` and `dart` MCP servers, STOP and tell the user how to enable them.

## Serverpod App Studio

The user works on this project in `Serverpod App Studio`, a desktop app for Mac and Windows (it works the same on both) that runs the Serverpod runner and shows the Flutter app in a live preview next to its server log. Where the skills say the user runs `serverpod start`, the user has `Serverpod App Studio` instead. The user may be new to programming: explain everything in plain, non-technical language, and NEVER ask the user to run command line tools.

In `Serverpod App Studio` the user can:

- Open the project, which starts the server and the Flutter app, or connects to them if they are already running. Closing the project stops them.
- See the app in the preview, as a phone (portrait or landscape) or on a desktop.
- Read the server's log (Logs → Show Logs).
- Hot Restart (⚡ button, ⌘R on Mac, Ctrl+R on Windows), which also reloads the preview, and Full Restart (circular arrow button, ⇧⌘R or Ctrl+Shift+R).
- Create and apply database migrations (Server menu, ⌘M or Ctrl+M).
- Put the app online on Serverpod Cloud (Publish to Cloud, in the side panel).

When nothing is running, start the runner with `serverpod runner start` in `golmez_server` as the skills describe. `Serverpod App Studio` connects to it by itself, and to a runner you restart with `serverpod runner stop` and `serverpod runner start`.

Keep the app inside `Serverpod App Studio`. Unless the user asks for it, NEVER:

- run `flutter run`, `serverpod start`, or anything else that launches the app on its own,
- launch the Flutter app on another device (Chrome, macOS, Windows, iOS, Android), open it in a web browser, or use `spawn_flutter_app`,
- leave the server stopped.

To show the user the app, tell them to look at the preview in `Serverpod App Studio`, or to open the project there if they have not. If the preview still shows the old app after a `hot_restart`, ask the user to press Hot Restart.

## Screenshots of the preview

To see the app as the user sees it in the preview, ask `Serverpod App Studio` for a screenshot:

1. Read `.appstudio/preview.json` in the project's root folder. `Serverpod App Studio` writes it while the project is open, and deletes it when the project closes: no file means the project is not open there. `screenshotUrl` is where to send the request and `token` is its password. Both change every time the project opens, so read the file again before each screenshot.
2. Send a POST with the token. On Windows, write `curl.exe`: in PowerShell, `curl` is a different command.

   ```sh
   curl -s -X POST -H "Authorization: Bearer <token>" <screenshotUrl>
   ```

3. The answer is JSON. `path` is the PNG it saved in `.appstudio/screenshots/`, with its `width` and `height` in pixels; open that file to look at it. An answer with `error` instead says why there is no screenshot, usually that the app is still starting.

The screenshot shows the app at the size the user picked (phone or desktop), without the phone frame around it. `preview.json` and the screenshots are in `.gitignore`; delete screenshots you no longer need.

## Keep Serverpod up to date

At the start of a session, compare `serverpod version` with the `serverpod` dependency in `golmez_server/pubspec.yaml`. If the CLI is newer, upgrade the project to the CLI's version with the `serverpod-upgrading` skill, then tell the user in a sentence or two. NEVER downgrade the project without asking first.

## Putting the app online

When a version of the app works and the user is happy with it, suggest putting it online on Serverpod Cloud, so others can use it: tell them to click **Publish to Cloud** in `Serverpod App Studio`'s side panel. Suggest it once the first version is finished, and again after a larger round of changes; not after every small edit, and not again in the same session if they said no.

The first time, Publish to Cloud walks the user through creating a Serverpod Cloud project; after that it updates the one they have. When it is done it shows the app's addresses. NEVER run `serverpod cloud` or `scloud` yourself: the user publishes from `Serverpod App Studio`.

Golmez is online since 2026-12-25, project `golmez`: the app is https://golmez.serverpod.space and the server https://golmez.api.serverpod.space. Its keys are stored there as passwords, apart from `passwords.yaml`: a key changed in one place has to be changed in the other. A new version closes no saved table, but tables in play stop for about a minute.

## Git

- Commit as you go, without being asked: one small commit for each finished piece of work (a model and its migration, an endpoint, a screen, a fix). Do not save everything up for one large commit.
- Commit only work that passes the checklist below. Commit generated code and migrations together with the change that caused them.
- Before each commit, look at `git status` and `git diff --cached`, and stage only the files that belong to it.
- Message: a short imperative subject saying what changed, such as `Add pouring and warmth`. Add a body only when the reason is not obvious.
- NEVER add `Co-Authored-By: Claude` or any other AI attribution to commit messages or pull requests.
- NEVER commit keys or passwords. They belong in `golmez_server/config/passwords.yaml`, which Git ignores. Never print that file's values.
- Work on `main`. Ask before pushing, force pushing or rewriting history. Pushing to `deploy` puts the app online.

## Checklist

After doing changes, in this order:

- `dart analyze` (CLI)
- `dart format` (CLI)
- `create_migration` and `apply_migrations` (MCP - only if necessary)
- Do `serverpod` MCP `hot_restart` if required (hot reload is done automatically). Will also hot restart Flutter app
- Run tests, if applicable (`dart test` in the server package)
- Check `serverpod` MCP `tail_server_logs` and `tail_flutter_logs` for any issues.

## Testing the app

If the user asks you to test the app:

1. Use `get_flutter_app_dtd` (`serverpod` MCP) to get the Flutter app's DTD
2. Pass the DTD to `connect_dart_tooling_daemon` (`dart` MCP) to connect to the app
3. Use `flutter_driver` (`dart` MCP) to navigate through the app

The app is launched from `golmez_flutter/lib/driver.dart`, which starts the Flutter driver extension with text entry emulation turned off so the app stays usable by hand. To let the driver type, set `enableTextEntryEmulation: true` there and `hot_restart` the app.

## About Golmez

A round table for 2 to 8 friends: pick a topic, think, talk in turns, pour (rate) each idea, make a plan together, and an AI owl judges it. The full specification and design book are in `docs/specs` (start with `INDEX.md`); copy wording, colours and layout from there.

- **Server** (`golmez_server/lib/src`): `table/table_engine.dart` holds every rule and clock of a sitting in plain Dart; `table/tables.dart` keeps running tables in memory, saves them to the database and restores them after a restart. `score/` counts points, `owl/` judges plans (Groq), `safety/` checks words, `voice/` makes captions (Gnani), `endpoints/` is the thin layer the app calls. `table/kinds.dart` has the other kinds of table (debate, hat, fixer, silent) and `table/halls.dart` runs a Hall of Tables. `care/` has the keepers' switches, costs, blocked people and topic changes; `shop/` has places, chairs, cups and bigger evenings: in development buying is practice and moves no money, in production only gift codes open things until Google Play is connected. Running tables live in one server's memory, so run one server only.
- **App** (`golmez_flutter/lib`): `kit/` is the design system (never use plain Material widgets when the kit has one), `table/link.dart` is the live connection, `screens/table_page.dart` shows the screen for the current phase. `/#/screen` is the big screen, `/#/t/1234` joins a table, `/#/p/12` is a public plan, `/#/keepers` is the team's console. A `Page56` with a `side` shows two columns on wide windows.
- **Look and feel:** `kit/terrace.dart` is the 3D terrace (`Terrace` on Home and Welcome, `Round` for the table in play, `Poke` for a character that answers a tap). `kit/fit.dart` (`Roll`) decides whether a page fits or scrolls; a test fails if a page scrolls by only a little. Anything that looks like a thing must do something when tapped. If the camera in `Eye` changes, change `terrace.py` in the spec too.
- **Pictures, not icons:** `kit/pics.dart` holds a small drawing for each icon name; `R`, `Tiles`, `Note`, `Line` and `Pic` use it by themselves. Never build a card out of a flat icon, a title, a subtitle and an arrow. Things to choose from are `Tiles`; an invitation on Home is said by somebody at the table (`Sitter.invite`). Plain icons are only for the bottom bar, the round buttons and the plan editor's tools.
- **Your place:** `kit/places.dart` draws every place, chair and cup. `tableLook` and `tableCup` say where the one table on screen stands; `Page56` puts up the wall and its light. Look at any page in another place with `GOLMEZ_LOOK=books`. Money never touches a score, a topic, time or the owl.
- **Things stand, they are not listed:** what one can do at a table is a drawn `Prop` with a name plate, not a long card with a sentence.
- **Nothing happens suddenly:** a talk is never cut off (the line finishes, then the bell asks the table), the time left in the talk is on every page of it, each new page opens with a sign (`signFor`), a tied shape is voted on again and then drawn by a coin, and one person is never counted as everybody. Keep it so when adding a phase or a vote.
- **Turns, chits and the board:** only a person who asks gets a turn (fewest turns, then who pressed in most turns of others). `owl/scribe.dart` writes the chit from the spoken words and its author can change it; without words the speaker types it. Every chit goes to the board (`looseChits`), there is no picking round.
- **Same Wi-Fi:** `table/nearby.dart` finds people by the network address of their open app, never stored, off with "Seen on this Wi-Fi". More than 40 on one network shows nobody.
- **Several players on one computer:** `/?player=2`, `/?player=3` in browser tabs are different people (development only). A phone on the same Wi-Fi can open the address in the lobby's invitation; without https it cannot use its microphone.
- **Privacy rules:** who poured what is never sent to anyone, sound is never stored, names are never sent to the owl. A plan is public only while every author agrees. A hall shows no plans until its host does, and the owl's scores last. A circle's shelf shows a member only their own plans and public ones.
- **People near a table** (`guests` in the table state) have no chair: the waiting chair at an open table, the audience at a hosted one. `Tables.seat` lets only seated people act; use `Tables.here` when guests may too.
- **Keepers:** every `keeper` call checks the list on the server. Names in a report need a reason, which is logged; closing an account and approving a World topic take two keepers. The first way in is `keeperCode` (12 letters or more) in `passwords.yaml`. Open tables are off in production until a keeper turns them on; prices (more than eight people need an open house) are on in development and off in production until then.
- **Settings** live on the player row. `Ease` in the kit follows it (word size, calm motion, captions, always type); the owl's language comes from the host.
- **Words** are deleted after thirty days (`care/words.dart`, at start and once a day), or at once for people who turned "Keep my words" off. Chits stay.
- **Real problems** (`problem` endpoint): all authors agree before a plan is sent, and three keepers vote with written reasons. The owl's score never decides, and no money is promised before a lawyer has read the rules.
- **World plans** go public only after a keeper has read them.
- **Keys** are `groqApiKey` and `gnaniApiKey` in `golmez_server/config/passwords.yaml`, which is never committed.
- **Tests:** `dart test test/unit` and `dart test test/integration` in the server; `flutter test test/screens_test.dart` in the app draws every screen (`GOLMEZ_SHOTS=<folder>` saves pictures, `GOLMEZ_SCALE=3` large ones for the spec's `screens/app`). With `GOLMEZ_LIVE=1`, `test/live` in both packages uses the real keys and running server; it spends the small daily Groq allowance, so run it only after larger changes.

<div align="center">

# Golmez

### Big problem? Pull up a chair.

**A round table game for 2 to 8 people in the same room.**
Everyone joins from their own phone, talks in turns, rates each idea and builds one plan together.
Only then does an AI owl judge it.

**[Play it now](https://golmez.serverpod.space)** · **[Big screen for a TV or laptop](https://golmez.serverpod.space/#/screen)** · **[Design book (PDF)](docs/specs/screens-book.pdf)**

![Tests](https://github.com/DilicalFlame/golmez-lighthouse/actions/workflows/tests.yml/badge.svg)
![Analyze](https://github.com/DilicalFlame/golmez-lighthouse/actions/workflows/analyze.yml/badge.svg)
![Format](https://github.com/DilicalFlame/golmez-lighthouse/actions/workflows/format.yml/badge.svg)

Built for **LightHouse x Serverpod**, Challenge 01: **Here, Together**

https://github.com/user-attachments/assets/e1ee8928-5c93-4615-9aec-1f016efbbfdd

<a href="https://github.com/DilicalFlame/golmez-lighthouse/blob/main/docs/readme/golmez-film.mp4"><img src="docs/readme/film-preview.webp" width="800" alt="Moments from the Golmez film: a monkey adopts a cat, friends sit down at a round table, make a plan and get 83 from the owl"></a>

**[Watch the film with sound](https://github.com/DilicalFlame/golmez-lighthouse/blob/main/docs/readme/golmez-film.mp4)** (2 min 53 s)

</div>

## At a glance

| | |
| --- | --- |
| **Challenge** | 01 Here, Together: many phones, one shared experience in the same place |
| **Live app** | https://golmez.serverpod.space |
| **Live API** | https://golmez.api.serverpod.space |
| **Serverpod Cloud project ID** | `golmez` |
| **Built with** | Flutter, Riverpod, Serverpod 4.2, PostgreSQL, Groq, Gnani |
| **Players** | 2 to 8 at a table, plus an optional shared big screen |

<div align="center">

![The Golmez website: friends around a lamp-lit round table](docs/readme/web-landing.png)

</div>

## The problem

Groups talk a lot and decide little. The loudest person wins, quiet people stay quiet, and an hour later nobody can say what was agreed.

*Gol mez* is Hindi for round table, where nobody sits at the head. Golmez turns "someone should do something" into a short game that ends with **one plan everybody helped to make**, whether the problem is phones at dinner or a monkey who adopted your cat.

## How a sitting works

| 1. Sit down | 2. Think alone | 3. Talk in turns | 4. Pour |
| :---: | :---: | :---: | :---: |
| <img src="docs/readme/lobby.png" width="200" alt="Lobby with a four digit table code and five friends around the table"> | <img src="docs/readme/think.png" width="200" alt="Private notes before the talk"> | <img src="docs/readme/listen.png" width="200" alt="Listening to a speaker with live captions"> | <img src="docs/readme/pour.png" width="200" alt="Rating an idea with a glass of chai, from cold to boiling"> |
| Join with a code, a QR or the same Wi-Fi | Private notes, so everyone arrives with something | Ask to speak. Whoever has had the fewest turns goes first | Rate each idea from cold to boiling. Nobody sees who poured what |

| 5. Keep the idea | 6. More, or the plan? | 7. Choose a shape | 8. Make it together |
| :---: | :---: | :---: | :---: |
| <img src="docs/readme/chit.png" width="200" alt="A spoken turn shortened to one paper chit"> | <img src="docs/readme/bell.png" width="200" alt="The table votes to keep talking or make the plan"> | <img src="docs/readme/shape.png" width="200" alt="Voting for a flowchart, steps, speech, invention, poster or scene"> | <img src="docs/readme/make.png" width="200" alt="A shared flowchart built from chits"> |
| AI shortens the turn to one chit. The speaker can change it | Time never cuts a talk off. The table votes | Flowchart, steps, speech, invention, poster or scene | Everyone edits one board, live |

| 9. Seal it | 10. The owl judges | Your own place |
| :---: | :---: | :---: |
| <img src="docs/readme/seal.png" width="200" alt="Reading the finished plan before sealing it"> | <img src="docs/readme/score.png" width="200" alt="The owl gives the plan 83 and two stars"> | <img src="docs/readme/place.png" width="200" alt="The table on a rainy balcony"> |
| Two thirds of the table must agree | Six marks, one shared score, and reasons | Change the place, the chairs and the cups |

### One screen for the whole room

Open [`/#/screen`](https://golmez.serverpod.space/#/screen) on a TV or laptop, and it follows the table live.

| Gather | Talk |
| :---: | :---: |
| <img src="docs/readme/screen-lobby.png" width="420" alt="Big screen with a QR code and the players"> | <img src="docs/readme/screen-talk.png" width="420" alt="Big screen with the speaker's words"> |
| **Make** | **Result** |
| <img src="docs/readme/screen-make.png" width="420" alt="Big screen with the shared flowchart"> | <img src="docs/readme/screen-result.png" width="420" alt="Big screen with the final score"> |

## How it answers the challenge

| The guide asks for | What Golmez does |
| --- | --- |
| **A truly shared experience, not a chat app** | A sitting needs at least two people. Every turn is answered by the others, and the result belongs to the table |
| **Joining the same place** | Four digit code, QR code, or finding people on the same Wi-Fi |
| **Rooms with a state** | Each sitting is saved in PostgreSQL and moves through clear phases, from lobby to closed |
| **Live updates** | Serverpod streaming methods send each change to every phone and the big screen, without refreshing |
| **Late joiners see the current state** | The server sends the whole current table on joining, and restores running tables after a restart |
| **Simple identity** | Play as a guest with a nickname, or add an email account later |
| **Leaving and cleaning up** | People can leave at any time. Tables close, and spoken words are deleted after 30 days |

## Try it in three minutes

You need two devices. A third for the big screen is optional.

1. On the first phone, open **[golmez.serverpod.space](https://golmez.serverpod.space)**, tap **Start a table** and choose the **Demo** pace.
2. Pick a topic. *Silly* is a good start.
3. On the second phone, tap **Join a table** and type the four digits.
4. Take a turn each, pour for each other, and make a plan.
5. Seal it, and wait for the owl.

No microphone? Every turn can be typed.

## Architecture

```mermaid
flowchart LR
  subgraph Devices
    P[Phones and browsers<br/>Flutter + Riverpod]
    B[Big screen<br/>Flutter web]
  end
  subgraph Cloud[Serverpod Cloud]
    E[Endpoints and streams]
    T[Table engine<br/>every rule and clock]
    D[(PostgreSQL)]
  end
  G[Gnani<br/>speech to text]
  Q[Groq<br/>chits, word check, owl]
  P <-->|typed client, live streams| E
  B <-->|live stream| E
  E <--> T
  T <-->|saved tables, plans, players| D
  E --> G
  E --> Q
```

**Choices worth a look**

- **The server owns the clock and the rules.** Phones only send what a person wants to do, so all devices agree. See [`table_engine.dart`](golmez_server/lib/src/table/table_engine.dart).
- **Each person gets their own view.** Private notes and individual ratings never leave the server for anyone else's device.
- **The AI arrives last.** People do the thinking. The owl gives six marks, and ordinary code adds up the score. See [`owl/`](golmez_server/lib/src/owl) and [`score.dart`](golmez_server/lib/src/score/score.dart).
- **Keys stay on the server.** The app never talks to Groq or Gnani by itself.
- **Everything is drawn in code.** The table, the people and the skies are painted by Flutter, and the terrace can be turned by hand. See [`kit/`](golmez_flutter/lib/kit).

### Privacy

- Sound is never stored.
- Who rated what is never shown to anyone.
- Players' names are not sent to the owl.
- A plan becomes public only while every author agrees.

## Project structure

| Folder | What is inside |
| --- | --- |
| [`golmez_server`](golmez_server) | Endpoints, table engine, scoring, AI, safety, database models and migrations |
| [`golmez_client`](golmez_client) | The typed client that Serverpod generates |
| [`golmez_flutter`](golmez_flutter) | The app, the big screen and the website |
| [`docs/specs`](docs/specs) | The full specification and design book. Start with the [index](docs/specs/INDEX.md) |

## Run it yourself

The easiest way is [Serverpod App Studio](https://serverpod.dev/appstudio): open this folder, and it starts the database, the server and the app.

<details>
<summary><b>Command line</b></summary>

You need Flutter 3.44.4 or newer.

```sh
dart install serverpod_cli
git clone https://github.com/DilicalFlame/golmez-lighthouse.git
cd golmez-lighthouse
flutter pub get
```

Create `golmez_server/config/passwords.yaml`. Git ignores this file. Use long random values of your own:

```yaml
shared:
  groqApiKey: 'your Groq key'
  gnaniApiKey: 'your Gnani key'
  keeperCode: 'a code of 12 letters or more'
development:
  database: 'random'
  redis: 'random'
  serviceSecret: 'random'
  emailSecretHashPepper: 'random'
  jwtHmacSha512PrivateKey: 'random'
  jwtRefreshTokenHashPepper: 'random'
```

Then start everything:

```sh
cd golmez_server
serverpod start
```

To play as several people on one computer, open the app in more tabs with `/?player=2`, `/?player=3` and so on.

</details>

## Tests

| Where | Command | What it covers |
| --- | --- | --- |
| `golmez_server` | `dart test` | Turns, votes, clocks, scoring, privacy and endpoints |
| `golmez_flutter` | `flutter test` | Every screen, drawn at several sizes |

A separate live test plays a whole two person game through the real screens. It passes against the [online server](https://golmez.serverpod.space).

## What is next

- Play evenings with real groups, and tune the pace from what we see
- An Android app on the Play Store, with real purchases for places, chairs and cups
- The buttons and pages in more Indian languages

---

<div align="center">

Made with Flutter and [Serverpod](https://serverpod.dev) for the LightHouse x Serverpod hackathon, December 2026.

</div>

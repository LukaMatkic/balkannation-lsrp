# BalkanNation: Los Santos RolePlay

BalkanNation: Los Santos RolePlay is a classic SA:MP roleplay server project that I have created around 2013. The server focuses on a balanced mix of gameplay and roleplay, with a large open-world Los Santos setting, economic systems, job progression, faction warfare, and player - driven interaction.

This project contains the Pawn game mode, custom scripts, MySQL integration, and server configuration used to run the server.

I used croatian language when I was writing code (use AI to do translation if necessary).

## Overview

The server is built around a realistic but accessible roleplay experience:

- Free-form player interaction and community-driven roleplay
- Jobs and legal activities for earning money
- Illegal jobs and faction-based gameplay
- Houses, businesses, vehicles, and property ownership
- Police, gangs, mafia-style organizations, and territory control
- Economy systems such as banking, fuel, GPS, lotto, and activity tracking
- Premium features and admin tools

## Drawbacks

- Mode is from 2012 and lacks "modern" SA:MP features
- Server was never tested with more than 10 players

## Main Features

### Roleplay and gameplay
- Los Santos setting
- Emphasis on cooperation, factions, and long - term progression
- A mix of RP and gameplay, without making the server feel overly restrictive

### Jobs and economy
- Legal jobs such as cleaner, mechanic, farmer, doctor, bus driver, truck driver, journalist, delivery worker, and printer
- Illegal jobs such as hitman, car thief, street racer, robber, and drug dealer
- Business ownership, houses, vehicle ownership, and profit systems
- Bank, fuel, GPS, lotto, and activity-based systems

### Factions and conflict
- Police and law enforcement gameplay
- Mafia and organization systems
- Gang zones, territory control, and faction-based conflicts
- Wanted system, prison mechanics, and crime reporting

### Server systems
- MySQL-backed data storage
- Login and registration flow
- Premium system and user progression
- Admin and GM support tools
- Streamer-based world and object systems

## Project Structure

- `gamemodes/gm.pwn` — main game mode source
- `server.cfg` — startup configuration
- `filterscripts/` — custom filterscripts
- `pawno/` — Pawn includes and compiler-related files
- `scriptfiles/` — server data and configuration files
- `plugins/` — required server plugins (windows & linux)

## Setup

1. Create new schema in MySQL server and use `sql/script.sql` to restore database
2. Update MySQL credentials in the `gamemodes/gm.pwn` (optional)
3. Rebuild `gamemodes/gm.pwn` (if you updated MySQL credentials)
2. Update the server configuration in `server.cfg` (optional).
4. Start the SA:MP server.

## Details

In the `docs` folder, you can find a PDF file that provides more detailed information about this server. The document describes the game mode; however, please note that I have recently relocated the gameplay from Los Santos Red Country to Los Santos. The gameplay itself remains the same, but the locations have changed. I originally wrote this document when advertising the server on a forum, so it may still be useful. Unfortunately, it is written in Croatian.

Also in the same folder I have added few images that I have saved when testing this mode.


## License

Feel free to use this SA:MP server however you'd like! :)

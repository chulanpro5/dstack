---
name: home
description: Create, use and tidy a project's Home, the one repo where agents start and where the project's knowledge, decisions, open work, secrets and pointers to its other repos live. Use when the user asks to set up a home, home repo or project memory; to resume work or save what was decided or learned in a project that has a Home or a `memory/` folder; to add or read a shared secret; or to restructure or clean up the Home.
---

# Home

A Home is the one repo where agents start work on a project. It holds what a fresh agent needs to carry on:
what the project is, what the user decided, what is in progress, what was learned, and where the other repos
are (local path, remote). Code stays in its own repo. An existing `memory/` folder counts as a Home.

You decide the structure, following [icm-architect](icm-architect/SKILL.md):

- **No Home yet:** use its Build mode.
- **Working:** follow the structure that is there, and save what the next session will need.
- **About once a month, or when it feels messy:** use its Restructure mode. Clean up stale and contradicting
  content too, not only the folders. Write the date in the entry file, so the next session knows when it was last done.

## The fixed part: secrets

Copy [template/secrets/](template/secrets/) into the Home as `secrets/` and keep it as it is. Files are encrypted
with [age](https://age-encryption.org) and only the `.age` files are committed. Its README says how to use it.
Never print a secret; refer to it by path. If the Home already encrypts its secrets another way, keep that.

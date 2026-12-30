---
name: project-home
description: Create, use and tidy a project's Home (`<project-name>-home`), the one place where agents start and where the project's knowledge, decisions, open work, secrets and pointers to its other repos live. Use when the user asks to set up a project home, home repo or project memory; to resume work or save what was decided or learned in a project that has a Home or a `memory/` folder; to add or read a shared secret; when the Home's `cleanup.md` shows no cleanup in the last month; or to restructure or clean up the Home.
---

# Project home

A project's Home is the one place where agents start work on it. It is named `<project-name>-home` and holds what a
fresh agent needs to carry on: what the project is, what the user decided, what is in progress, what was learned,
and where the other repos are (local path, remote).

It is personal: it belongs to one user and their agents, not to a team. It can be a folder inside the repo, which is
enough when the project is one repo and only the user works in it, or a private repo of its own beside the others.
An existing `memory/` folder counts as a Home; do not rename or move it unless the user asks.

An agent should find the Home from wherever the user starts it: a code repo, the folder that holds the repos, or the Home
itself. In each of those places, leave a short pointer to the Home's entry file, in a file the user's agent loads by
itself there. Point, do not copy, and keep the pointer out of the git of a repo shared with other people, as with the Home.

The Home is for agents. You decide the structure, following [icm-architect](icm-architect/SKILL.md):

- **No Home yet:** use its Build mode, then add the fixed parts below.
- **Working:** follow the structure that is there, and keep the Home [persistent](#persistent).
- **Cleanup due:** use its Restructure mode, as described next.

## Persistent

The Home exists so the project outlives any one session. A session can end at any moment, and its chat, its memory and
its working files may go with it. When that happens, a fresh agent that reads only the Home should carry on where this
one stopped, without asking the user again and without losing anything the user decided. So whatever would be lost if
this session ended now belongs in the Home now, not at the end.

Give the Home's entry file this purpose too, because agents often work in a Home without loading this skill.

## Just a folder

A Home is the user's personal working folder, no more and no less. Git and GitHub are only there to sync it and to undo
mistakes, so do not treat it like a standard code repo:

- Put the user's files in as they are. Do not mask, redact or rewrite them. A file that holds live credentials goes in
  `secrets/`, whole and unmasked.
- Do not add process, extra copies or structure the user did not ask for. Use the simplest layout that works.

## Cleanup

[`cleanup.md`](template/cleanup.md) in the Home records each cleanup. Have the entry file tell agents to check it at the
start of a session. If the last entry is over a month old, clean up; if not, leave the structure alone.

Do it quietly: in a background subagent or after the user's own task, without asking for approval, including where
icm-architect asks for it. Git is the undo, so start from a committed state and commit the result. Clean stale and
contradicting notes too, not only the folders, but leave the content of the user's own files as it is. Never lose a
decision of the user that still holds. If only the user can settle something, note it in the Home and raise it when it
matters to the work at hand. Changing nothing is a fine result; add the entry anyway.

## Fixed parts

Copy these from [template/](template/) into the Home and keep their form:

- `cleanup.md`: the cleanup record.
- `secrets/`: files encrypted with [age](https://age-encryption.org); only the `.age` files are committed. Its README says
  how to use it. Never print a secret; refer to it by path. If the Home already encrypts its secrets another way, keep that.

## Sync

The Home syncs through a private GitHub repo: its own, or the one it sits in. Files too heavy for git go to an S3-compatible bucket, with a pointer in
the Home (what it is, where it is). How to set up the bucket is still open: agree it with the user the first time a
project needs it, and write it down in that Home.

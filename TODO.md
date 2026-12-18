# TODO

## Run the web ide as a separate service

Today `mc-python` runs two processes from `python/mc-python-start`: socat
(the `localhost:4711` → `spigot-python:4711` relay that `mcpi` needs) and
code-server (the web ide on port 8080). It works, but one container with two
processes is less clean: they cannot be restarted, stopped or logged
separately, and the start script has to watch both.

Split code-server into its own compose service:

- [ ] Add a `web-ide` service that uses the same image
      (`damian-barsotti/mc-python`), `user`, `working_dir` and volumes as
      `mc-python` (`./workdir:${HOME}`, `/etc/passwd`, `/etc/group`).
- [ ] Give it `network_mode: "service:mc-python"`, so it shares the network
      of `mc-python` and `localhost:4711` (socat) still works from the ide's
      terminal and run button.
- [ ] Keep `ports: '127.0.0.1:8080:8080'` on `mc-python`: with
      `network_mode: service:...` a service cannot publish ports itself.
- [ ] `mc-python` goes back to `command: socat TCP-LISTEN:4711,fork TCP:spigot-python:4711`.
- [ ] `web-ide` runs a start script with the code-server part of
      `mc-python-start`: the Machine setting for
      `python.defaultInterpreterPath`, installing `ms-python.python`, and
      `exec code-server --bind-addr 0.0.0.0:8080 --auth none ...`. Use
      `init: true` and `depends_on: [mc-python]`.
- [ ] Fix the scripts that check for exactly 2 containers, which would see 3:
      `start.sh` (`ps -aq`), `run.sh` and `run-spigot.sh` (`ps -q`). Better to
      check each needed service by name, e.g.
      `docker compose ps -q --status running mc-python`.
- [ ] Update `README.md` and `CLAUDE.md`, and test `./install.sh`,
      `./start.sh`, `./stop.sh`, `./run.sh python test/test.py` and the run
      button in the web ide.

## Create the container user at start-up, without mounting /etc/passwd

`mc-python` runs as the host user (`user: "${UID}:${GID}"`) and mounts the
host's `/etc/passwd` and `/etc/group` read-only, only so that the container
knows that user: its name and, above all, its `HOME` (where `./workdir` is
mounted and where code-server keeps its settings and extensions). Without
the mounts `HOME` becomes `/` and nothing can be saved.

Instead, create the user inside the container each time it starts (the
PUID/PGID pattern), so the image works for any UID/GID without rebuilding:

- [ ] Remove `user:` and the `/etc/passwd` and `/etc/group` volumes from
      `mc-python` in `docker-compose.yml`; pass the IDs as environment
      variables instead (`PUID: ${UID}`, `PGID: ${GID}`).
- [ ] Mount the work folder at a fixed path that does not depend on the
      host: `./workdir:/home/student`, with `working_dir: /home/student`.
- [ ] Add an entrypoint that runs as root and:
  - [ ] creates the group and the user if missing:
        `groupadd -o -g "$PGID" student` and
        `useradd -o -u "$PUID" -g "$PGID" -d /home/student -s /bin/bash student`
        (`-o` allows IDs already used in the image, e.g. GID 20 on macOS);
  - [ ] does not `chown` `/home/student`, which is the host's `./workdir`;
  - [ ] drops root and runs `mc-python-start` as that user, e.g.
        `exec setpriv --reuid="$PUID" --regid="$PGID" --init-groups mc-python-start`
        (`setpriv` is in util-linux, already in Debian; `gosu` is an
        alternative) with `HOME=/home/student`.
- [ ] `docker compose exec` enters as root by default: make `run.sh` use
      `exec -u student` (or `-u "$UID:$GID"`), so files created from it
      belong to the user.
- [ ] Settings already saved in `workdir/` may contain the old home path
      (e.g. `/home/damian`); check code-server and the Python extension
      still work after the move to `/home/student`.
- [ ] Update `README.md` and `CLAUDE.md`, and test on Linux and on Windows
      (WSL2): `whoami` and `echo $HOME` from `./run.sh` and from the web
      ide's terminal, writing in `workdir/`, file ownership on the host,
      `./run.sh python test/test.py` and the run button.

Simpler alternative, if rebuilding per user is acceptable: create the user
at build time with `ARG UID`/`ARG GID` passed from `.env` by `install.sh`
(`build: args:` in `docker-compose.yml`) and `USER student` in the
Dockerfile, so the container never runs as root.

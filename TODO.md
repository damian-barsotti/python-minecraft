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

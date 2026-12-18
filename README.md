# Python Minecraft

Dockerized Python Minecraft API for the book [Learn to Program with Minecraft](https://nostarch.com/programwithminecraft).

## Install instructions

### Install Docker

See [Docker](https://docs.docker.com/get-docker/).

### Windows

On Windows everything runs inside WSL2 (Windows Subsystem for Linux).

1. Open PowerShell as administrator and install WSL2 with Ubuntu and
   Docker Desktop:

   ```powershell
   wsl --install
   winget install -e --id Docker.DockerDesktop
   ```

1. Reboot.
1. Open Docker Desktop and enable WSL integration for Ubuntu
   (Settings → Resources → WSL Integration).
1. Open the Ubuntu terminal and clone this repository there (not under
   `/mnt/c`), so the scripts keep Linux line endings:

   ```sh
   git clone https://github.com/damian-barsotti/python-minecraft.git
   cd python-minecraft
   ```

1. Install a Minecraft Java Edition launcher of your choice on Windows.
1. Continue with [Run](#run). All the `./*.sh` commands below are run in
   the Ubuntu terminal.

On Windows the easiest way to program is the [web ide](#web-ide-vs-code-in-a-web-browser),
which runs in the Windows web browser. The Idle ide opens a Linux window:
Windows 11 supports it out of the box, but Windows 10 needs an X server,
for example `winget install -e --id marha.VcXsrv`.

### Run

```sh
./install.sh
```                      

```sh
./start.sh
```                      

and wait until
```sh
./logs.sh
```
finishes.

### Lunch Minecraft

1. Start minecraft luncher.
1. Select '1.16.5' Minecraft's version.
1. Select Multiplayer game.
1. Select Minecraft Server.

### To Lunch Idle ide

```sh
./ide.sh
```
'workdir' git folder is mounted at home inside the ide.

### Web ide (VS Code in a web browser)

```sh
./web-ide.sh
```
and open <http://localhost:8080> in a web browser. The first time it
installs the Python extension. Programs are saved in the 'workdir' folder,
as with Idle, and are run from the editor's terminal or its run button.
Press `Ctrl+C` in the terminal where `./web-ide.sh` runs to stop it.

The web ide has no password, so it is only reachable from this computer.

If you installed before the web ide was added, run `./install.sh` and
`./start.sh` again.

### Stop server

```sh
./stop.sh
```

### Show Spigot logs

```sh
mc-log.sh
```

### Send server commands

Any Minecraft server command can be sent from the terminal, without the
leading `/`. For example:

```sh
./mc-send.sh time set day
./mc-send.sh gamerule doDaylightCycle false
./mc-send.sh weather clear
```

The output is shown in the Spigot logs (see above).

### Define server operator

To type commands in the game chat (`T` key), for example `/time set day`,
the player must be a server operator. Otherwise the server answers
"I'm sorry, but you do not have permission...".

```sh
./mc-send.sh op <player name>
```

### Reset world

```sh
/docker-compose.sh down
```
and remove `mc-svr` folder

# Python Minecraft

Dockerized Python Minecraft API for the book [Learn to Program with Minecraft](https://nostarch.com/programwithminecraft).

## Install instructions

### Install Docker

See [Docker](https://docs.docker.com/get-docker/).

### Windows

On Windows everything runs inside WSL2 (Windows Subsystem for Linux).

1. Open PowerShell as administrator and install WSL2 with Ubuntu, Docker
   Desktop and the Minecraft launcher:

   ```powershell
   wsl --install
   winget install -e --id Docker.DockerDesktop
   winget install -e --id Mojang.MinecraftLauncher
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

1. Continue with [Run](#run). All the `./*.sh` commands below are run in
   the Ubuntu terminal.

On Windows 10 the ide also needs an X server, for example
`winget install -e --id marha.VcXsrv`. Windows 11 does not need it.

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

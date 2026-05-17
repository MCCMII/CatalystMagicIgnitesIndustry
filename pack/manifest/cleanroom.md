# Cleanroom Target

Recommended loader target: Cleanroom Loader `0.5.12-alpha`.

This is the current recommended build checked on 2026-05-17. Use Java 25 for Cleanroom client and server testing. Keep a Forge `14.23.5.2860` fallback target for launchers or users that cannot run Cleanroom yet.

## Install shape

- Client, direct Cleanroom route: import the Cleanroom MMC zip in Prism/MultiMC, use Java 25, then copy this pack's `.minecraft` contents into that instance.
- Client, Forge-compatible export route: keep a Forge 1.12.2 export, include Fugue, Scalar Legacy, and Cleanroom Relauncher, then relaunch to Cleanroom from Java 8.
- Server: run the Cleanroom installer with `--installServer`, use Java 25, then include Fugue and Scalar Legacy in `mods/`.

## Initial mod choices

- Use Botania `r1.10-364.4` for Minecraft `1.12.2`.
- Use Botania: Garden of Glass `GardenOfGlass.jar` for the 1.12.2 skyblock mode.
- Use Bubbles `2.4.10` instead of Baubles when targeting Cleanroom. If an incompatibility shows up, the fallback is Baubles `1.12-1.5.2`, but Bubbles is the maintained Cleanroom recommendation.

## Server world type

For the 1.12.2 Garden of Glass target, set `level-type=botania-skyblock` before generating the world. Delete the existing world folder before switching this value on a real server.

First-launch test note: if Cleanroom or the exact Botania build rejects the legacy `botania-skyblock` value, try the newer documented Forge value `botania:gardenofglass` and record the result here.

## Sources

- https://download.cleanroommc.com/
- https://cleanroommc.com/wiki/end-user-guide/installation/install-client
- https://cleanroommc.com/wiki/end-user-guide/installation/install-server
- https://cleanroommc.com/wiki/end-user-guide/preparing-your-modpack
- https://www.curseforge.com/minecraft/mc-mods/botania/files/3330934
- https://www.curseforge.com/minecraft/mc-mods/botania-garden-of-glass/files/2391198
- https://www.curseforge.com/minecraft/mc-mods/bubbles-a-baubles-fork

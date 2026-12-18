# Nya Quest  <img src="assets\Vanilla_Mini_Sitting.png" align="right" width="150">

Beat Saber Quest mod for displaying nya-tastic images from various anime themed web APIs

*GIFs could crash on Quest 1*

## Usage
Nya's settings can be accessed from either the Mod Settings panel or from within Nya's setting modal

### Resetting Nya's Floating Screen Position
Nya features a floating screen, allowing Nya to be accessed outside of the gameplay setup panel. In the event that this floating screen gets stuck somewhere inaccessible it's position can be reset from mod settings panel. The position can also be reset from Nya's settings modal. 
### Supported Image Sources
**Note: I don't own any of these sources so I can't guarantee the images will always be appropriate**
* [Fluxpoint.dev](https://fluxpoint.dev/api)
* [Animals (https://some-random-api.com)](https://some-random-api.com/)
* [Animu (https://some-random-api.com)](https://some-random-api.com/)
* [Nekos.Best (https://nekos.best)](https://nekos.best/)
* [Nekosia (https://nekosia.cat)](https://nekosia.cat/)
* [Local Files](#local-files)
### Local Files
In order for local files to work there must be compatible images in the sfw / nsfw files found in Nya's folder in `/sdcard/Pictures/Nya/`.
The compatible file types are PNG, JPEG, GIF.
Images which are downloaded via Nya will also be placed in the sfw / nsfw folders.
## Installation
[Install](https://bsmg.wiki/quest-modding.html#installation) the latest version of [Nya Quest](https://github.com/FrozenAlex/Nya-quest/releases/latest).
## Contribution
Feel free to point out any suggestions or improvements by submitting a PR or contacting me on Discord ([FrozenAlex](https://discordapp.com/users/150649616772235264)).

## Credits

* [Sirspam](https://github.com/Sirspam) - the creator of the original [Nya](https://github.com/Sirspam/Nya) 
* [RedBrumbler](https://github.com/RedBrumbler) - for making a lot of tools I use, including a better gif implementation
* [Futuremappermydud](https://github.com/Futuremappermydud) - for the original code of the port
* [zoller27osu](https://github.com/zoller27osu), [Sc2ad](https://github.com/Sc2ad) and [jakibaki](https://github.com/jakibaki) - [beatsaber-hook](https://github.com/sc2ad/beatsaber-hook)
* [raftario](https://github.com/raftario)
* [Lauriethefish](https://github.com/Lauriethefish), [danrouse](https://github.com/danrouse) and [Bobby Shmurner](https://github.com/BobbyShmurner) for [this template](https://github.com/Lauriethefish/quest-mod-template)


## Build instructions

Install [QPM2](https://github.com/QuestPackageManager/QPM.CLI/releases/tag/bleeding2),
CMake 3.25 or newer and Ninja. Run these commands from the repository root.

```sh
qpm2 ndk resolve --download
qpm2 restore
qpm2 qmod zip
```

This builds `Nya.qmod` for Beat Saber 1.47.0 on Quest with NDK 30. The
game version comes from `bs-cordl`. The stripped library is in `build/libNya.so`
and the unstripped copy is in `build/debug/libNya.so`.

### PowerShell development commands

After resolving the NDK and restoring dependencies, use `./build.ps1` for a
debug build or `./build.ps1 -Release` for an optimized build. Add `-Clean`
to rebuild from scratch. `./buildQMOD.ps1 Nya -Release` also packages the
build as `mods/Nya.qmod`.

With Nya and its dependencies already installed on the headset,
`./copy.ps1 -Log` builds the mod, copies it over ADB, restarts Beat Saber
and starts logging.

## Debug recommendations

### Oculus developer tool
It's an extension for VSCode that helps with debugging. It's kinda whack but it works (Only on Windows)
[VS Marketplace Link](https://github.com/Lauriethefish/quest-mod-template)

<img src="cover.jpg"  style="max-width: 300px" />

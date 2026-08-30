# MCC_AudioPlayer

Public MUI custom class (`AudioPlayer.mcc`) that subclasses `Area.mui`. It
shows a waveform and spectrum of a WAV or raw PCM file and plays it through
AHI, with play/pause, stop, rewind and click-to-seek.

Extracted from [AmigaGPT](https://github.com/sacredbanana/AmigaGPT) so other
MUI programs can reuse it.

## Requirements

- MUI 3 or later
- AHI for playback (the gadget still draws without it)
- AmigaOS 3.1+ (68020), AmigaOS 4.1, or MorphOS

## Building

Do not run `make` on the host. Use the Docker scripts:

```bash
./build_os3.sh
./build_os4.sh
./build_morphos.sh
```

`CLEAN=1` wipes the object directory first. `DEBUG=1` builds with `-g -Og`.

Outputs land in `out/AudioPlayer_OS3.mcc` (or `_OS4` / `_MorphOS`).

## Packaging

```bash
./package.sh
```

builds all three platforms and writes `out/MCC_AudioPlayer.lha`.

## Installation on an Amiga

Extract the LHA and run `Install-MCC_AudioPlayer`, or copy the matching
binary to `MUI:Libs/MUI/AudioPlayer.mcc` (AmigaOS) or
`SYS:Classes/MUI/AudioPlayer.mcc` (MorphOS).

## Using the class

```c
#include <mui/AudioPlayer_mcc.h>

Object *player = AudioPlayerObject,
    MUIA_Frame, MUIV_Frame_Group,
    MUIA_AudioPlayer_FileName, "RAM:phrase.wav",
    TAG_DONE;

DoMethod(player, MUIM_AudioPlayer_Play);
DoMethod(player, MUIM_AudioPlayer_Service); /* pump AHI while idle */
```

Set `MUIA_AudioPlayer_SampleRate`, `MUIA_AudioPlayer_Channels`,
`MUIA_AudioPlayer_Bits` and `MUIA_AudioPlayer_LittleEndian` before the
filename when the file is raw PCM rather than WAV.

The class is loaded from the system MUI class drawer. Do not call
`MUI_CreateCustomClass` yourself.

Autodocs covering every attribute and method, plus WAV/PCM examples,
are in `docs/MCC_AudioPlayer.doc` (also shipped in `Developer/Autodocs`
of the LHA).

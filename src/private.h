#ifndef AUDIOPLAYER_PRIVATE_H
#define AUDIOPLAYER_PRIVATE_H

#include <devices/ahi.h>
#include <exec/types.h>
#include <graphics/gfx.h>
#include <graphics/rastport.h>
#include <intuition/intuition.h>
#include <libraries/mui.h>
#include <SDI_compiler.h>
#include <SDI_hook.h>
#include "mui/AudioPlayer_mcc.h"

#define WAVE_COLS 256
#define WAVE_BANDS 8

struct AudioPlayerData {
    struct MUI_EventHandlerNode eh;
    BOOL eventHandlerAdded;
    BOOL dragging;
    BOOL hasAudio;
    UBYTE fileName[256];
    UBYTE peaks[WAVE_COLS];
    UBYTE bands[WAVE_COLS][WAVE_BANDS];
    ULONG durationMs;
    ULONG positionMs;
    struct BitMap *cacheBm;
    struct RastPort cacheRp;
    LONG cacheWidth;
    LONG cacheHeight;
    BOOL cacheValid;
    BOOL playing;
    BOOL paused;
    BOOL hasSpeech;
    UBYTE pressedBtn;
    ULONG command;
    UBYTE *pcm;
    ULONG pcmBytes;
    ULONG pcmAlloc;
    ULONG sampleRate;
    ULONG ahiType;
    ULONG frameSize;
    ULONG playOffset;
    ULONG playStartOffset;
    ULONG playStartMs;
    ULONG rawSampleRate;
    UWORD rawChannels;
    UWORD rawBits;
    BOOL rawLittleEndian;
    struct MsgPort *ahiPort;
    struct AHIRequest *ahiReq;
    BOOL ahiBusy;
    struct MUI_InputHandlerNode ihn;
    BOOL ihnAdded;
    ULONG penWave;
    ULONG penPeak;
    ULONG penSpec;
    ULONG penBack;
    ULONG penBar;
    ULONG penText;
};

#endif

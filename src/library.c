#include <libraries/mui.h>
#include "SDI_compiler.h"
#include "SDI_lib.h"
#include "SDI_hook.h"
#include "Debug.h"
#include "mui/AudioPlayer_mcc.h"
#include "private.h"
#include "version.h"

#define VERSION LIB_VERSION
#define REVISION LIB_REVISION
#define CLASS MUIC_AudioPlayer
#define SUPERCLASS MUIC_Area
#define INSTDATA AudioPlayerData
#define USERLIBID CLASS " " LIB_REV_STRING " (" LIB_DATE ")"
#define MASTERVERSION 19
#define MIN_STACKSIZE 8192


#if defined(__amigaos4__)
CONST APTR VecTable68K[] = {(APTR)-1};
#endif

#include "shellstart.c"
#include "mccinit.c"

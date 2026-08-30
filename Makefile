# AudioPlayer.mcc - AmigaOS 3
CC = m68k-amigaos-gcc
STRIP = m68k-amigaos-strip

CLASS = AudioPlayer_OS3.mcc
SRC_DIR = src
INC_DIR = include
BUILD_DIR = build/os3/obj
OUT_DIR = out

OBJECTS = $(BUILD_DIR)/library.o $(BUILD_DIR)/AudioPlayer.o

CCFLAGS = -I$(INC_DIR) -I$(SRC_DIR) -m68020 -Wextra -Wno-unused-function \
	-Wno-discarded-qualifiers -Wno-int-conversion -noixemul \
	-DNO_INLINE_STDARG -D__AMIGAOS3__ -D__amigaos3__
ifeq ($(DEBUG),1)
	CCFLAGS += -DDEBUG -g -Og
else
	CCFLAGS += -Ofast -fomit-frame-pointer
endif
LDFLAGS = -nostartfiles -noixemul -m68020
LDLIBS = -lamiga -lmui 

.PHONY: all clean

all: $(OUT_DIR)/$(CLASS)

clean:
	$(RM) -r $(BUILD_DIR) $(OUT_DIR)/$(CLASS) $(OUT_DIR)/$(CLASS).debug $(OUT_DIR)/$(CLASS).map

$(BUILD_DIR) $(OUT_DIR):
	mkdir -p $@

$(BUILD_DIR)/library.o: $(SRC_DIR)/library.c | $(BUILD_DIR)
	$(CC) $(CCFLAGS) -D__NOLIBBASE__ -c -o $@ $<

$(BUILD_DIR)/AudioPlayer.o: $(SRC_DIR)/AudioPlayer.c | $(BUILD_DIR)
	$(CC) $(CCFLAGS) -c -o $@ $<

$(OUT_DIR)/$(CLASS): $(OBJECTS) | $(OUT_DIR)
	$(CC) $(LDFLAGS) -o $@.debug $(OBJECTS) $(LDLIBS) -Wl,-Map=$@.map
	$(STRIP) --preserve-dates -R.comment -S -o $@ $@.debug

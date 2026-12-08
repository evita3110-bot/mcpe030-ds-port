# devkitPro / libnds build
.SUFFIXES:
TARGET := mcpe030_ds
BUILD := build
SOURCES := source
INCLUDES :=
CFLAGS := -O2 -Wall -Wextra -mcpu=arm946e-s -mtune=arm946e-s
CXXFLAGS := $(CFLAGS) -fno-exceptions -fno-rtti -std=gnu++17
LDFLAGS :=
LIBS := -lnds9 -lfat
ifeq ($(strip $(DEVKITPRO)),)
$(error DEVKITPRO is not set. Install devkitPro Nintendo DS toolchain.)
endif
include $(DEVKITPRO)/libnds/include/nds_rules

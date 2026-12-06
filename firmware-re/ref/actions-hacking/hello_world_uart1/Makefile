
TARGET = hello_world_uart1

TOOLCHAIN ?= /home/lis/projects/rzx-27/gcc-patched-snapshots/0/rzx27-toolchain/bin/mipsel-linux-

CC = $(TOOLCHAIN)gcc
CPP = $(TOOLCHAIN)cpp
LD = $(TOOLCHAIN)gcc
AS = $(TOOLCHAIN)as
OBJCOPY = $(TOOLCHAIN)objcopy
OBJDUMP = $(TOOLCHAIN)objdump

VERSION = 2273

CFLAGS = -Wall -Wextra -march=mips32 -nostdlib -Os -c -ffunction-sections -fdata-sections \
	-falign-functions=0 -ffreestanding -DSOC_VERSION=$(VERSION)

OBJS = ../common/crt0_$(VERSION).o
LDSCRIPT= ../common/iram_$(VERSION).lds
OBJS += main.o

LDFLAGS = -march=mips32 -T$(LDSCRIPT) -nostartfiles  \
	-nostdlib -Xlinker -Map=$(TARGET).map -Wl,--gc-sections

all: $(TARGET).bin
	ls -ls $(TARGET).bin

%.o: %.c
	$(CC) $(CPPFLAGS) $(CFLAGS) $(INCDIRS) $< -o $@

%.o: %.S
	$(CC) $(CFLAGS) -c $< -o $@

$(TARGET).elf : $(OBJS)
	$(LD) $(LDFLAGS) $(OBJS) $(LIBDIRS) $(LIBS) -o $(TARGET).elf

$(TARGET).bin : $(TARGET).elf
	$(OBJCOPY) -O binary $(TARGET).elf $(TARGET).bin

clean:
	rm -f $(OBJS)
	rm -f $(TARGET).elf
	rm -f $(TARGET).bin
	rm -f $(TARGET).map

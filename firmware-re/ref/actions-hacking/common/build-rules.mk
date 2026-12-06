TOOLCHAIN ?= mipsel-linux-
ADFU ?= ./adfu.py

CC = $(TOOLCHAIN)gcc
CPP = $(TOOLCHAIN)cpp
LD = $(TOOLCHAIN)gcc
AS = $(TOOLCHAIN)as
SIZE = $(TOOLCHAIN)size
OBJCOPY = $(TOOLCHAIN)objcopy
OBJDUMP = $(TOOLCHAIN)objdump

SOC_VERSION ?= ATJ2259C

ifeq ($(SOC_VERSION),ATJ2259C)
SOC_SERIE := 2259
else ifeq ($(SOC_VERSION),ATJ2273C)
SOC_SERIE := 2273
else ifeq ($(SOC_VERSION),ATJ2273S)
SOC_SERIE := 2273
else
$(error "$(SOC_VERSION)" is not supported at the moment)
endif

EXTRA_CFLAGS ?=

CFLAGS = -Wall -Wextra -march=mips32r2 -mno-dsp -nostdlib -Os -ffunction-sections -fdata-sections \
	-falign-functions=0 -ffreestanding -flto -DSOC_VERSION=$(SOC_VERSION) -I../common $(EXTRA_CFLAGS)

OBJS = ../common/crt0_$(SOC_SERIE).o \
       ../common/uart_$(SOC_VERSION).o \
       ../common/pmu_$(SOC_VERSION).o \
       ../common/cmu_$(SOC_VERSION).o \
       ../common/brom_$(SOC_VERSION).o \
       ../common/dram_$(SOC_VERSION).o \
       ../common/nand_$(SOC_VERSION).o \
       ../common/timer_$(SOC_VERSION).o \
       ../common/mips24k_$(SOC_VERSION).o \
       ../common/mmc_$(SOC_VERSION).o \

OBJS += main.o

LDSCRIPT= ../common/iram_$(SOC_SERIE).lds

LDFLAGS = -march=mips32r2 -mno-dsp -T$(LDSCRIPT) -nostartfiles  \
	-nostdlib -flto -Xlinker -Map=$(TARGET).map -Wl,--gc-sections

all: $(TARGET).bin

%_$(SOC_VERSION).o: %.c
	@echo "CC $<"
	@$(CC) $(CFLAGS) -c $< -o $@

%_$(SOC_SERIE).o: %.c
	@echo "CC $<"
	@$(CC) $(CFLAGS) -c $< -o $@

%.o: %.c
	@echo "CC $<"
	@$(CC) $(CFLAGS) -c $< -o $@

%.o: %.S
	@echo "AS $<"
	@$(CC) $(CFLAGS) -c $< -o $@

$(TARGET).elf : $(OBJS)
	@echo "LD $@"
	@$(LD) $(LDFLAGS) $(OBJS) $(LIBDIRS) $(LIBS) -o $@
	@$(SIZE) $@

$(TARGET).bin : $(TARGET).elf
	@echo "BIN $@"
	@$(OBJCOPY) -O binary $< $@

clean:
	rm -f $(OBJS)
	rm -f $(TARGET).elf
	rm -f $(TARGET).bin
	rm -f $(TARGET).map

# execute target on the device

ifeq ($(SOC_VERSION),ATJ2259C)
LOAD_ADDRESS := 0xb4044400
ENTRY_ADDRESS := 0xb4044400
else ifeq ($(SOC_VERSION),ATJ2273C)
LOAD_ADDRESS := 0xb4060800
ENTRY_ADDRESS := 0xb4060800
else ifeq ($(SOC_VERSION),ATJ2273S)
LOAD_ADDRESS := 0xb4060800
ENTRY_ADDRESS := 0xb4060800
else
$(error "$(SOC_VERSION)" is not supported at the moment)
endif


ABSPATH_TO_BIN := $(abspath $(TARGET).bin)
run: $(TARGET).bin
	$(ADFU) upload $(ABSPATH_TO_BIN) $(LOAD_ADDRESS)
	$(ADFU) run    $(ENTRY_ADDRESS)


Nombre = UMFOS
KEYMAP ?= ES #ES=spanish, US=english
#!!Uncomment "HERE-KEYMAP!!" if you do not use WSL2, as WSL2 does not need "-k es" or "-k en-us"

Casm = nasm
CC = gcc
CFlags = -ffreestanding -m32 -fno-pie -nostdlib -DKEYBOARD_$(KEYMAP) #-c -> da un .o
Linker = ld
LFile = -T linker.ld
LFlags= -m elf_i386 --oformat binary
QEMU = qemu-system-i386
#qemu's keyboard
ifeq ($(KEYMAP),ES)
	QKeymap = #-k es  #HERE-KEYMAP!!
else
	QKeymap = #-k en-us #HERE-KEYMAP!!
endif

lugar_temp = .gitignore/build_NO_METER_NADA
archivo_boot = boot/boot.asm
archivo_entrada = boot/kernel_entry.asm

lugar_kernel = kernel
archivo_idt = kernel/idt.c

lugar_stdlib = kernel/lib/stdlib

lugar_drivers = drivers

all: $(Nombre)

$(Nombre): $(lugar_temp)/$(Nombre)_image
	$(QEMU) -fda $(lugar_temp)/$(Nombre)_image -boot a $(QKeymap)

$(lugar_temp)/$(Nombre)_image: $(lugar_temp)/boot.bin $(lugar_temp)/kernel.bin
	cat $(lugar_temp)/boot.bin $(lugar_temp)/kernel.bin> $(lugar_temp)/$(Nombre)_image
	truncate -s 1440k $(lugar_temp)/$(Nombre)_image

$(lugar_temp)/boot.bin: $(archivo_boot)
	$(Casm) -f bin $(archivo_boot) -o $(lugar_temp)/boot.bin


$(lugar_temp)/kernel.bin: $(lugar_temp)/kernel_main.o $(lugar_temp)/kernel_entry.o $(lugar_temp)/asm_tools.o $(lugar_temp)/pantalla_con_VGA.o $(lugar_temp)/asm_kernel_tools.o $(lugar_temp)/idt.o $(lugar_temp)/asm_keyboard_tools.o $(lugar_temp)/keyboard_PS2.o $(lugar_temp)/str.o $(lugar_temp)/mem.o $(lugar_temp)/buf.o
	$(Linker) $(LFlags) $(LFile) $(lugar_temp)/kernel_entry.o $(lugar_temp)/kernel_main.o $(lugar_temp)/asm_tools.o\
	 $(lugar_temp)/pantalla_con_VGA.o $(lugar_temp)/asm_kernel_tools.o $(lugar_temp)/idt.o $(lugar_temp)/asm_keyboard_tools.o\
	 $(lugar_temp)/keyboard_PS2.o $(lugar_temp)/str.o $(lugar_temp)/mem.o $(lugar_temp)/buf.o -o $(lugar_temp)/kernel.bin

############################
$(lugar_temp)/kernel_entry.o: $(archivo_entrada)
	$(Casm) -f elf32 $(archivo_entrada) -o $(lugar_temp)/kernel_entry.o

$(lugar_temp)/asm_kernel_tools.o: $(lugar_kernel)/asm_kernel_tools.asm
	$(Casm) -f elf32 $(lugar_kernel)/asm_kernel_tools.asm -o $(lugar_temp)/asm_kernel_tools.o

$(lugar_temp)/asm_tools.o: $(lugar_drivers)/asm_tools.asm
	$(Casm) -f elf32 $(lugar_drivers)/asm_tools.asm -o $(lugar_temp)/asm_tools.o

$(lugar_temp)/asm_keyboard_tools.o: $(lugar_drivers)/asm_keyboard_tools.asm
	$(Casm) -f elf32 $(lugar_drivers)/asm_keyboard_tools.asm -o $(lugar_temp)/asm_keyboard_tools.o

###############################
$(lugar_temp)/kernel_main.o: $(lugar_kernel)/kernel_main.c $(lugar_kernel)/kernel_root.h
	$(CC) $(CFlags) -c $(lugar_kernel)/kernel_main.c -o $(lugar_temp)/kernel_main.o

$(lugar_temp)/idt.o: $(archivo_idt)
	$(CC) $(CFlags) -c $(archivo_idt) -o $(lugar_temp)/idt.o

$(lugar_temp)/pantalla_con_VGA.o: $(lugar_drivers)/pantalla_con_VGA.c
	$(CC) $(CFlags) -c $(lugar_drivers)/pantalla_con_VGA.c -o $(lugar_temp)/pantalla_con_VGA.o

$(lugar_temp)/keyboard_PS2.o: $(lugar_drivers)/keyboard_PS2.c
	$(CC) $(CFlags) -c $(lugar_drivers)/keyboard_PS2.c -o $(lugar_temp)/keyboard_PS2.o

###############################

###STDLIB######################
$(lugar_temp)/str.o: $(lugar_stdlib)/str.asm
	$(Casm) -f elf32 $(lugar_stdlib)/str.asm -o $(lugar_temp)/str.o

$(lugar_temp)/mem.o: $(lugar_stdlib)/mem.asm
	$(Casm) -f elf32 $(lugar_stdlib)/mem.asm -o $(lugar_temp)/mem.o

$(lugar_temp)/buf.o: $(lugar_stdlib)/buf.asm
	$(Casm) -f elf32 $(lugar_stdlib)/buf.asm -o $(lugar_temp)/buf.o
###############################
clean:
	rm $(lugar_temp)/*

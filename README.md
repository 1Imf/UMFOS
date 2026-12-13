# UMFOS

UMFOS is a small and basic operative system

Directory's order:
-boot: a 32-bit bootloader, a "hello world" ("hola mundo"), the GDT and the kernel entry file to call the main function
-drivers: drivers like the screen or the key board
-kernel: the kernel files
    -> in kernel/lib/ there are allocated the libraries
-potato: useless files...

TO-DO list:
    [x] Make a "Hello world"
    [x] Print text using the BIOS functions
    [x] Read the sectors that contain the kernel
    [x] Make the GDT and enable 32-bit Protected Mode
    [x] Make the linker script and the kernel entry
    [x] Make the driver for a VGA screen
    [x] Make and enable the IDT while remapping the PIC
    [x] Make the driver for an PS/2 keyboard
    [] Create my own standar library
    [] Create an small shell
    [] Dynamic memory management
    [] Prepare the .img or .iso for VirtualBox and prepare GitHub's documentation

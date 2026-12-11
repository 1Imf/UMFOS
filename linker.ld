ENTRY(_begin_os)

SECTIONS{
    . = 0x1000; /*donde empieza*/

    /*damos un orden*/
    .text : ALIGN(4){
        *kernel_entry.o(.text)
        *(.text)
    }

    .rodata : ALIGN(4){
        *(.rodata*)
    }
    .data : ALIGN(4){
        *(.data)
    }
    .bss : ALIGN(4){
        *(COMMON)
        *(.bss)
    }
    /*quitar cosas que añade gcc*/
    /DISCARD/ :
    {
        *(.comment)
        *(.eh_frame)
        *(.note.gnu.build-id)
    }
}

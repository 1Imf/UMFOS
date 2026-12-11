;llamar a main según se llegue a saltar a 0x1000 (donde cae el kernel tras la int 0x13)
;call main as the CPU jumps to 0x1000 (where the kernel falls after the int 0x13)

[bits 32]
[extern main]
global _begin_os
_begin_os:
    call main
    jmp $

;Here the segment registers
CODE_SEG equ 8
DATA_SEG equ 16

gdt_inicio:
dd 0 ;The 1st null
dd 0

;In offset 8 (CODE_SEG): the descriptor of the code segment (execute)
dw 0xffff ;limit
dw 0 ;base
db 0 ;base

db 10011010b ;1st flags: 1 present, 00 ring 0, 1 code/data + type: 1 (code), 0 (no cornforme??), 1 (reading allowed), 0 (not accessed) = 0x9a
db 11001111b ;2nd flags + limit = cf
db 0 ;base



;In offset 16 (DATA_SEG): the descriptor of the data segment (read and write)
dw 0xffff ;limit
dw 0 ;base
db 0 ;base

db 10010010b ;1st flags + type: 0 (not code), 0 (no ¿¿cornforme?? <- it expands upwards), 1 (reading allowed), 0 (not accessed) = 0x92
db 11001111b ;2nd flags + limit = cf
db 0 ;base
gdt_fin:

;size minus 1 in the 2 first bytes, where it starts in the 4 next bytes
gdt_descriptor:
    dw gdt_fin - gdt_inicio -1
    dd gdt_inicio

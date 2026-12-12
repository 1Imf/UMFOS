global enable_idt_entry
extern enable_idt
global modif_PIC

extern idt_cpu_handler
global idt_dir_table

global port_byte_in
global port_byte_out

port_byte_in:
    xor eax, eax
    mov dx, [esp + 4]
    in al, dx
    ret

port_byte_out:
    mov al, [esp + 8]
    mov dx, [esp + 4]
    out dx, al
    ret


enable_idt_entry:
    cli
    call enable_idt
    lidt [eax]
    call modif_PIC
    sti
    ret

modif_PIC:
    ;ICW1: begin configuration
    mov al, 0x11
    mov dx, 0x20 ;master PIC control port, 0x21 data
    out dx, al
    mov dx, 0xa0 ;slave PIC control port, 0xa1 data
    out dx, al

    ;ICW2: new vector offset
    mov al, 32 ;new index on the new IDT
    mov dx, 0x21
    out dx, al
    mov al, 40
    mov dx, 0xa1
    out dx, al

    ;ICW3: master-slave connection
    mov al, 0x2 ;first the slave for use less movs
    out dx, al
    mov al, 0x4
    mov dx, 0x21
    out dx, al

    ;ICW4: operation mode
    mov al, 1
    out dx, al
    mov dx, 0xa1
    out dx, al

    ;IRQ Masks (1 -> disable the interruption which occupies that slot, that bit) (1 byte for each in total)
    mov al, 0xff ;slave ;cambiar segun vaya creando las funciones correspondientes
    out dx, al
    mov al, 11111101b ;master
    mov dx, 0x21
    out dx, al
    ret


pusha_call_popa_iret:
    pusha ;8 registers -> 32 bytes
    
    push dword [esp + 36]  ;parameter 2 (codigo)
    push dword [esp + 36]  ;parameter 1 (exc)
    call idt_cpu_handler
    hlt
    add esp, 8

    popa
    add esp, 8
    sti
    iret

%macro IDT_HANDLER_noCodigo 1 ;"%macro" + name + number of parameters
global idt_cpu_handler_entry_%1
idt_cpu_handler_entry_%1: ;'%' -> parameter and its number after it, "%%" for the tags
    cli
    push 0 ;we enter the parameters (0 as there are not)
    push %1 ;we insert te exception number
    jmp pusha_call_popa_iret
%endmacro

%macro IDT_HANDLER_siCodigo 1 ;"%macro" + name + number of parameters
global idt_cpu_handler_entry_%1
idt_cpu_handler_entry_%1: ;'%' -> parameter and its number after it, "%%" for the tags
    cli
    push %1 ;we insert te exception number
    jmp pusha_call_popa_iret
%endmacro

%macro IDT_HANDLER_reserved 1 ;"%macro" + name + number of parameters
global idt_cpu_handler_entry_%1
idt_cpu_handler_entry_%1: ;'%' -> parameter and its number after it, "%%" for the tags
    cli
    push 0 ;we enter the parameters (0 as there are not)
    push %1 ;we insert te exception number
    jmp pusha_call_popa_iret
%endmacro

;first the exceptions without error code
IDT_HANDLER_noCodigo 0
IDT_HANDLER_noCodigo 1
IDT_HANDLER_noCodigo 2
IDT_HANDLER_noCodigo 3
IDT_HANDLER_noCodigo 4
IDT_HANDLER_noCodigo 5
IDT_HANDLER_noCodigo 6
IDT_HANDLER_noCodigo 7
;la 8 con codigo
IDT_HANDLER_noCodigo 9
;10-14 con codigo
;15 reservada
IDT_HANDLER_noCodigo 16
;17 con codigo
IDT_HANDLER_noCodigo 18 ;esta es especialita aunque no tenga codigo
IDT_HANDLER_noCodigo 19
IDT_HANDLER_noCodigo 20
;21 con codigo
;22-27 reservadas
IDT_HANDLER_noCodigo 28
;29 y 30 con codigo

;then exceptions with error code
IDT_HANDLER_siCodigo 8
IDT_HANDLER_siCodigo 10
IDT_HANDLER_siCodigo 11
IDT_HANDLER_siCodigo 12
IDT_HANDLER_siCodigo 13
IDT_HANDLER_siCodigo 14
IDT_HANDLER_siCodigo 17
IDT_HANDLER_siCodigo 21
IDT_HANDLER_siCodigo 29
IDT_HANDLER_siCodigo 30

;finally the reserved exceptions
IDT_HANDLER_reserved 15
IDT_HANDLER_reserved 22
IDT_HANDLER_reserved 23
IDT_HANDLER_reserved 24
IDT_HANDLER_reserved 25
IDT_HANDLER_reserved 26
IDT_HANDLER_reserved 27
IDT_HANDLER_reserved 31


;make a table with the directions using nasm and iterate it with C
;hacer una tabla de direcciones con nasm que recorrer con C
section .rodata
idt_dir_table:
%assign i 0 ;a for in nasm
%rep 32
dd idt_cpu_handler_entry_%+i ;paste the value in 'i' to the tag
%assign i i+1
%endrep

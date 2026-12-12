global PIC_handler_keyboard_entry
extern PIC_handler_keyboard

PIC_handler_keyboard_entry:
    pusha
    call PIC_handler_keyboard

    mov al, 0x20
    out 0x20, al
    popa
    iret

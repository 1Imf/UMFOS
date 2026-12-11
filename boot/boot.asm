[org 0x7c00]
;
;cargar el kernel en la ram
;load the kernel into ram
;
num_sectores equ 32
mov cx, num_sectores
push cx

xor ax, ax
mov es, ax ;es:bx is the destination

mov ah, 0x02 ;sector to read
mov al, num_sectores ;number of sectors (each 1 is 512 bytes, 32 -> 16kB)
mov ch, 0 ;cilinder number
mov cl, 0x02 ;sector number (this bootloader is in the 1st, the next is on the next one, the 2nd)
mov dh, 0 ;head number ;the disk unit appears in dl, it is provided by the BIOS upon startup
mov bx, 0x1000 ;es:bx is the destination

int 0x13
jc error ;the carry flag is set to 1 if there occurs a lecture error
pop cx
cmp al, cl ;"al" contains the number of sectors read
jne error
call activate_protected_mode

;
;The global descriptor table (GDT) and enable 32-bit protected mode
;
activate_protected_mode:
cli

;enable GDT
lgdt [gdt_descriptor]

;enable protected mode
mov eax, cr0
or eax, 1
mov cr0, eax

;the far jump
jmp CODE_SEG:initialize_protected_mode ;it is segment:destination


error:
mov ah, 0x0e
mov bx, msg_error
mov cx, msg_error_l

print:
mov al, [bx]
int 0x10
inc bx
dec cx
cmp cx, 0
jne print
jmp $

msg_error db 'Disk read error', 0
msg_error_l equ $-msg_error
%include "boot/gdt.asm"

;
;End transition and call the kernel, finally
;
[bits 32]
initialize_protected_mode:
    ;load data selector is literally doing mov from ax
    mov ax, DATA_SEG
    mov ds, ax
    mov ss, ax
    mov es, ax
    mov fs, ax
    mov gs, ax

    ;ubicate the stack
    mov ebp, 0x90000
    mov esp, ebp

    call 0x1000
    jmp $


times 510-($-$$) db 0
dw 0xaa55

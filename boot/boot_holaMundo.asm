[org 0x7c00]
mov ah, 0x0e
mov bx, msg
mov cx, msg_l

.print_str:
mov al, [bx]
int 0x10
dec cx
inc bx
cmp cx, 0
jne .print_str
jmp $

msg db 'Hola mundo', 0
msg_l equ $-msg

times 510-($-$$) db 0
dw 0xaa55

global str_append
global pop

str_append:
    mov eax, [esp + 4] ;buffer
    mov edx, eax
    movzx ecx, byte [esp + 8] ;letter

.append_loop:
    cmp byte [edx], 0
    lea edx, [ecx + 1] ;does not touch the flags
    jne .append_loop

    mov word [edx - 1], cx
    ret


pop:
    mov edx, [esp + 4] ;buffer
    cmp byte [edx], 0
    je .return
.pop_loop:
    cmp byte [edx], 0
    lea edx, [edx + 1]
    jne .pop_loop

    movzx eax, byte [edx - 2]
    mov byte [edx - 2], 0
    ret

.return:
    xor eax, eax
    ret

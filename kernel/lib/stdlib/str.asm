global strlen
global strcmp
global int_to_ascii
global strcpy

strlen:
    mov eax, [esp + 4]
    mov ecx, eax

    .len_loop:
    cmp byte [eax], 0
    je .end
    inc eax
    jmp .len_loop
    .end:
    sub eax, ecx
    ret


strcmp:
    mov eax, [esp + 4]
    mov edx, [esp + 8]

.cmp_loop:
    movzx ecx, byte [eax]
    cmp cl, [edx]
    jne .not_equal
    test cl, cl
    jnz .cmp_str
    
    xor eax, eax
    ret
    
    .not_equal:
    mov eax, 1
    ret

    .cmp_str:
    inc eax
    inc edx
    jmp .cmp_loop


int_to_ascii:
    push edi
    push esi
    sub esp, 16
    mov eax, [esp + 28] ;number
    lea esi, [esp + 15] ;move into the stack the inverted str, but using esi as ptr for the upcoming rep
    mov byte [esi], 0

    test eax, eax
    jns .not_neg
    neg eax

.not_neg:
    mov ecx, 0xCCCCCCCD
.int_loop:
    mov edi, eax
    mul ecx ;[(eax/10)<<3] lands in edx 
    shr edx, 3
    mov eax, edx

    lea edx, [edx + edx*4] ;lea makes fast the multiplication
    lea edx, [edx*2 - '0']
    sub edi, edx
    dec esi
    mov [esi], dil ;edi, not edx

    test eax, eax
    jnz .int_loop

    mov edi, [esp + 32]
    cmp dword [esp + 28], 0
    jge .positive
    mov byte [edi], '-'
    inc edi

.positive:
    lea ecx, [esp + 16]
    sub ecx, esi
    cld
    rep movsb

    add esp, 16
    pop esi
    pop edi
    mov eax, [esp + 8]
    ret

strcpy:
    mov eax, [esp + 4]
    mov ecx, [esp + 8]
    mov edx, ecx

    .len_loop: ;from strlen()
    cmp byte [ecx], 0
    inc ecx
    je .end
    jmp .len_loop
    .end:
    sub ecx, edx
    mov edx, ecx

    shr ecx, 2
    push edi
    push esi
    mov edi, [esp + 12]
    mov esi, [esp + 16]
    cld
    rep movsd

    mov ecx, edx
    and ecx, 3
    rep movsb

    pop esi
    pop edi
    ret

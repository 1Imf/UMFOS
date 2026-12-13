global memcpy
global memset

memcpy:
    push edi
    push esi

    mov edi, [esp + 12] ;destination
    mov esi, [esp + 16] ;source
    mov ecx, [esp + 20] ;number of bytes
    
    mov edx, ecx
    shr ecx, 2 ;mov words is faster
    cld
    rep movsd
    
    mov ecx, edx
    and ecx, 3 ;ecx % 4
    rep movsb

    pop esi
    pop edi
    ret


memset:
    push edi
    
    mov edi, [esp + 8] ;destination
    movzx eax, byte [esp + 12] ;val
    mov ecx, [esp + 16] ;number of bytes
    imul eax, eax, 0x01010101 ;mov to eax the result of eax * 0x01010101 (0x01 -> byte 1, 0x0100 -> byte 2, ...)

    mov edx, ecx
    shr ecx, 2
    cld
    rep stosd

    mov ecx, edx
    and ecx, 3
    rep stosb

    pop edi
    mov eax, [esp + 4]
    ret

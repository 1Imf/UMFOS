global write_b
global read_b
global kprint_en_VGA
global scroll_down
global clear_screen_VGA

write_b:
    mov eax, [esp + 4]
    mov ecx, [esp + 8]
    mov [eax], cl
    ret

read_b:
    mov ecx, [esp + 4]
    xor eax, eax
    mov al, [ecx]
    ret


kprint_en_VGA:
    mov edx, [esp + 4]
    mov eax, [esp + 12]
    shl eax, 1

    cmp dl, 10 ;'\n'
    jne .no_cambio_linea ;;;;;;;;;;;AQUI
    call cambio_linea
    shr eax, 1
    ret
    .no_cambio_linea:

    cmp eax, 0xf9f
    jb .fin
    call scroll_down
    sub eax, 160

    .fin:
    mov ecx, [esp + 8]
    shl cx, 8
    mov cl, dl
    add eax, 0xb8000
    mov [eax], cx

    mov eax, 1
    ret


scroll_down:
    push edi
    push esi

    cld ;incrementa esp y edi, por se se ha pasado por std antes (que lo hace hacia atrás)
    mov edi, 0xb8000 ;destino
    mov esi, 0xb8000 + 160 ;origen
    mov ecx, 960 ;numero de words a mover (24 filas * 80 bytes / 2 bytes por word)
    rep movsd ;lo copia todo

    mov esi, eax
    mov eax, 0x07200720 ;es ' ' y color negro fondo, gris claro la letra para que se vea el cursor(necesité que me ayudara la IA a solucionarlo :( ) (0x20 + 0x07)
    mov ecx, 40 ;una fila
    rep stosd ;se llenas

    mov eax, esi
    pop esi
    pop edi
    ret


clear_screen_VGA:
    cld
    mov edi, 0xb8000
    mov eax, 0x07200720
    mov ecx, 1000
    rep stosd
    ret


cambio_linea:
    ;eax: offset; devolver en eax lo que se ha desplazado
    push ebx

    cmp eax, 
    jb .siguiente

    .siguiente:
    mov ebx, eax
    xor edx, edx
    mov ecx, 160
    div ecx
    
    mov eax, ecx
    sub eax, edx
    pop ebx
    ret

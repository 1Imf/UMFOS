global write_b
global read_b
global kprint_en_VGA
global scroll_down
global clear_screen_VGA
global get_cursor
global set_cursor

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


clear_screen_VGA:
    cld
    mov edi, 0xb8000
    mov eax, 0x07200720
    mov ecx, 1000
    rep stosd
    ret


kprint_en_VGA: ;hacer inicio, comprobar \n con su scroll down y calcular su offset si sí, scroll down y lo de las letras normales
    mov edx, [esp + 4] ;letter
    mov eax, [esp + 12] ;offset
    shl eax, 1

    cmp dl, 10
    je .line_change
    cmp dl, 8
    je .backspace
    cmp dl, 9
    je .tabulator

    .check_scroll:
    cmp eax, 0xf9f ;el final esta en 0xb8000 + 0xf9f (3999 bytes)
    jb .no_scroll
    call scroll_down
    sub eax, 160
    jmp .check_scroll

    .no_scroll:
    mov ecx, [esp + 8] ;color
    shl cx, 8
    mov cl, dl
    mov [eax + 0xb8000], cx
    
    shr eax, 1
    sub eax, [esp + 12]
    inc eax
    ret

    .backspace:
    test eax, eax
    jz .return
    mov word [eax + 0xb7ffe], 0x0720 ;fill the cell with ' ', 0xb8000 - 2 = 0xb7ffe
    mov eax, -1 ;go back 1 cell


    .return:
    ret

    .tabulator:
    mov edx, eax ;offset in eax (in bytes, cells * 2)
    shr eax, 1
    and eax, 7
    mov ecx, 8
    sub ecx, eax ;how many cells to fill
    mov eax, ecx

    .tab_loop:
    mov word [edx + 0xb8000], 0x0720
    add edx, 2
    loop .tab_loop
    ret


    .line_change:
    mov ecx, 160
    xor edx, edx
    div ecx
    sub ecx, edx

    ;call insertar ;meter ' ' y mover lo que había

    mov eax, ecx
    shr eax, 1
    ret


scroll_down:
    push edi
    push esi

    cld ;increment esi and edi when using "rep" (clear direction flag), just in case there was an "std" before
    mov edi, 0xb8000 ;destination
    mov esi, 0xb8000 + 160 ;origin
    mov ecx, 960 ;number of words to move (24 rows * 80 bytes / 2 bytes per word)
    rep movsd ;to copy everything (movs + d (double word))

    mov esi, eax
    mov eax, 0x07200720 ;it is ' ' and, black background and, instead of black, light gray letter so the cursor is visible (0x20 + 0x07)
    mov ecx, 40 ;one row
    rep stosd ;it fills from eax's content (stos + d (double word))

    mov eax, esi
    pop esi
    pop edi
    ret



get_cursor:
    ;send to port 0x3d4 the number 14 and read the high bytein the port 0x3d5, then send the 15 and read the low byte
    ;in into cpu and out out of the cpu, used -> in destination, port; out port, origin
    xor eax, eax
    mov al, 15
    mov dx, 0x3d4
    out dx, al
    inc dx
    in al, dx
    mov cl, al

    dec dx
    mov al, 14
    out dx, al
    inc dx
    in al, dx

    shl ax, 8
    mov al, cl
    ret


set_cursor:
    ;as get but writing
    mov ecx, [esp + 4]
    mov dx, 0x3d4
    mov al, 14
    out dx, al
    inc dx
    mov al, ch
    out dx, al

    dec dx
    mov al, 15
    out dx, al
    inc dx
    mov al, cl
    out dx, al
    ret

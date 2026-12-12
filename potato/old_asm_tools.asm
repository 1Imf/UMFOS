.tabulator:
    mov ecx, eax ;offset in eax (in bytes, cells * 2)
    mov edx, 0xcccccccd ;for divide by 10
    mul edx
    shr edx, 7 ;edx = eax // 160

    imul edx, edx, 160 ;
    mov eax, ecx
    sub ecx, edx
    mov edx, 160
    sub edx, ecx

    shr edx, 1
    cmp edx, 4 ;spaces * 2 = bytes
    mov ecx, 4 ;from 1 to 4 spaces
    cmovbe ecx, edx

    mov edx, eax
    mov eax, ecx ;prepare the return

    .tab_loop:
    mov word [edx + 0xb8000], 0x0741
    add edx, 2
    loop .tab_loop
    ret

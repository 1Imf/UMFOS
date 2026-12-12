#include "./kernel_root.h"

int main(){
    enable_idt_entry();
    clear_screen_VGA();
    kprint_VGA('a', 0x1f);

    clear_screen_VGA();
    str_length_print_VGA("bbbbbbbbb\nbbbbbbbbbcd", 0xf, 19);
    while (1){}

    return 0;
}

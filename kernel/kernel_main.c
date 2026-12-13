#include "./kernel_root.h"

int main(){
    enable_idt_entry();
    clear_screen_VGA();

    str_print_VGA("Welcome!!!", 0x0b);
    while (1){}

    return 0;
}

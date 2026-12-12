#define DRIVERS

#ifndef KERNEL
#include "./../kernel/kernel_root.h"
#endif

//general
void write_b(char * lugar, char byte); //in asm tools
char read_b(char * lugar);

//VGA screen
void kprint_VGA(char letra, char color);
int kprint_en_VGA(char letra, char color, char * offset); //offset from where the VGA memory starts
void str_print_VGA(char * str, char color);
void str_length_print_VGA(char * str, char color, unsigned int length);
void clear_screen_VGA();
void scroll_down(); //////Puedo aprobechar su forma en otro momento
//void memory_copy(); //was for scrolling the screen, now it is entirely in asm

unsigned short get_cursor();
void set_cursor(short word); //higher byte + lower byte


//keyboard (PS/2)
void PIC_handler_keyboard(); //in asm_keyboard_tools.asm
void PIC_handler_keyboard_entry();

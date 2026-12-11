#define DRIVERS

#ifndef KERNEL
#include "./../kernel/kernel_root.h"
#endif


void kprint_VGA(char letra, char color);
int kprint_en_VGA(char letra, char color, char * offset); //offset from where the VGA memory starts
void str_print_VGA(char * str, char color);
void str_length_print_VGA(char * str, char color, unsigned int length);
void clear_screen_VGA();
void scroll_down(); //////Puedo aprobechar su forma en otro momento

unsigned short get_cursor();
void set_cursor(short word); //higher byte + lower byte

void port_byte_in();
void port_byte_out();



void write_b(char * lugar, char byte); //in asm tools
char read_b(char * lugar);
//void memory_copy(); //was for scrolling the screen, now it is entirely in asm


#ifndef STDLIB
#define STDLIB
#endif

#ifndef KERNEL
#include "./../kernel_root.h"
#endif


//In str.asm
int strlen(char str[]); //returns the lenght of the string
int strcmp(char str1[], char str2[]); //returns 0 if they are equal
char * strcpy(char * dest, char * origin); //copies from origin to dest and returns the dest
char * int_to_ascii(int num, char dest[]); //moves to dest[] and returns the ascii string

//In mem.asm
void memcpy(uint8_t * dest, uint8_t * src, int num_bytes); //copies num_bytes bytes from src to dest
uint8_t * memset(uint8_t * dest, uint8_t val, uint32_t len); //fill in dest len bytes with val, and return dest

//In buf.asm
char * str_append(char buffer[], char letter); //adds a letter to the end of the buffer and returns its beginning
char pop(char buffer[]); //removes and returns the last letter of the buffer

//80 columns ("col"), 25 rows; dir base = 0xb8000
//it is saved: char + color{4 low bits: text; 4 high bits: background}
//=> offset = (row * 80 + col) * 2

/*
control port: 0x3d4; data port: 0x3d5
registers: 0x0e(14, high byte) + 0x0f (15, low byte) -> 1999 in total = offset/2 (calculated by character, not by byte)
*/

#include "./drivers_root.h"

char * offset_actual = (char *) 0;
void kprint_VGA(char letra, char color){
    offset_actual+=kprint_en_VGA(letra, color, offset_actual);
    set_cursor((unsigned short) (int) offset_actual);
}

//in asm tools
/*void kprint_en_VGA(char letra, char color, char * offset){
    write_b(offset, letra);
    write_b((offset + 1), color);
}*/

void str_print_VGA(char * str, char color){
    char i = * str;
    while(i!=0){
        kprint_VGA(i, color);
        i=* ++str;
    }
}

void str_length_print_VGA(char * str, char color, unsigned int length){
    for (int i=length; i>0; i--){
        kprint_VGA(* str++, color);
    }
}

//in asm better
/*void clear_screen_VGA(){
    offset_actual = 0;
    for (char * i= (char *) 0; i< (char *) 1999; i++){
        kprint_en_VGA(' ', 0x0, i);
    }
}*/

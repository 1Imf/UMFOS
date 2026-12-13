#include "./drivers_root.h"

#if !defined(KEYBOARD_ES) && !defined(KEYBOARD_US)
    #define KEYBOARD_ES
#endif


#ifdef KEYBOARD_US
//A basic table with the translation of the scancodes (asked to AI (Gemnai) to make it)
const char scancode_map[] = {
    0,  27, '1', '2', '3', '4', '5', '6', '7', '8', '9', '0', '-', '=', '\b',
    '\t', 'q', 'w', 'e', 'r', 't', 'y', 'u', 'i', 'o', 'p', '[', ']', '\n',
    0, 'a', 's', 'd', 'f', 'g', 'h', 'j', 'k', 'l', ';', '\'', '`', 0, '\\',
    'z', 'x', 'c', 'v', 'b', 'n', 'm', ',', '.', '/', 0, '*', 0, ' ',
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
};

const char scancode_map_shift[] = {
    0,  27, '!', '@', '#', '$', '%', '^', '&', '*', '(', ')', '_', '+', '\b',
    '\t', 'Q', 'W', 'E', 'R', 'T', 'Y', 'U', 'I', 'O', 'P', '{', '}', '\n',
    0, 'A', 'S', 'D', 'F', 'G', 'H', 'J', 'K', 'L', ':', '"', '~', 0, '|',
    'Z', 'X', 'C', 'V', 'B', 'N', 'M', '<', '>', '?', 0, '*', 0, ' ',
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
};
const char scancode_map_altgr[88] = { 0 };

#endif

#ifdef KEYBOARD_ES
//the scancodes for an spanish keyboard, 'ñ' = 0xa4 and 'Ñ' = 0xa5
const char scancode_map[] = {
    0,  27, '1', '2', '3', '4', '5', '6', '7', '8', '9', '0', '\'', 0, '\b',
    '\t', 'q', 'w', 'e', 'r', 't', 'y', 'u', 'i', 'o', 'p', '`', '+', '\n',
    0, 'a', 's', 'd', 'f', 'g', 'h', 'j', 'k', 'l', '\xA4', '{', '|', 0, '}',
    'z', 'x', 'c', 'v', 'b', 'n', 'm', ',', '.', '-', 0, '*', 0, ' ',
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '<'
};

const char scancode_map_shift[] = {
    0,  27, '!', '"', 0, '$', '%', '&', '/', '(', ')', '=', '?', 0, '\b',
    '\t', 'Q', 'W', 'E', 'R', 'T', 'Y', 'U', 'I', 'O', 'P', '^', '*', '\n',
    0, 'A', 'S', 'D', 'F', 'G', 'H', 'J', 'K', 'L', '\xA5', '[', 0, 0, ']',
    'Z', 'X', 'C', 'V', 'B', 'N', 'M', ';', ':', '_', 0, '*', 0, ' ',
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '>'
};

const char scancode_map_altgr[] = {
    0,  0, '|', '@', '#', '~', 0, '\xAA', 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '[', ']', 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '{', '\\', 0, '}',
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '|'
};

#endif



//'\b' = backspace
static int is_shift = 0;
static int extended = 0;
static int is_alt_gr = 0;
void PIC_handler_keyboard(){
    uint8_t scancode = port_byte_in(0x60); //Make Code (when pressed a key): scancode < 0x80; Break Code: scancode | 0x80 (the 7th bit is on)
    
    if (scancode == 0xe0){ //extended key
        extended = 1;
        return;
    }
    if (extended){ //check alt gr
        extended = 0;
        if (scancode == 0x38){
            is_alt_gr = 1;
        }
        else if (scancode == 0xb8){
            is_alt_gr = 0;
        }
        return;
    }
    
    if (scancode==0x2a || scancode==0x36){
        is_shift = 1;
        return;
    }
    if (scancode==0xaa || scancode==0xb6){
        is_shift = 0;
        return;
    }

    char l;
    if (scancode & 0x80) return; //Break Code in this "if"
    if (scancode >= 88) return; //keys like F1

    if (is_shift) {l = scancode_map_shift[scancode];}
    else if (is_alt_gr) {l = scancode_map_altgr[scancode];}
    else {l = scancode_map[scancode];}

    if (l) kprint_VGA(l, 0xf);
}

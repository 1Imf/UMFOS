
#ifndef DRIVERS
#include "./../drivers/drivers_root.h" //drivers root
#endif
#ifndef STDLIB
#include "./lib/stdlib.h"
#endif

#ifndef KERNEL
#define KERNEL

#include <stdint.h>

//kernel functions
int main();
void enable_idt_entry(); //an asm function for entering the enable idt function (enable_idt) //funcion en asm que da comienzo a la que la hace
struct idt_ptr * enable_idt(); //enables the IDT table
void modif_PIC(); //remaps the PIC 
uint8_t port_byte_in(uint16_t port);
void port_byte_out(uint16_t port, uint8_t byte);

//IDT
struct idt_entry{
    uint16_t offset_l; //low word of the direction of the handler | direccion memoria handler (low)
    uint16_t selector; //0x8, code segment descriptor in the GDT table
    uint8_t zero_reservado; //0 always
    //type (4 bits gate type (0xe -> 32-bit interrupt gate) + null bit (storage segment (S) in the GDT, here 0) + 2 bits of priv level + P (present, 1))
    uint8_t atributos;
    uint16_t offset_h; //high word of the direction of the handler | direccion memoria handler (high)
}__attribute__((packed));

struct idt_ptr{ //for lidt
    uint16_t tamano;
    uint32_t ubicacion;
}__attribute((packed));

//all the interruptions and exceptions...
//todas la interrupciones y excepciones...
void idt_cpu_handler(uint32_t exc, uint32_t codigo); //exc -> exception number, codigo -> error code of the exception (I introduce 0 to those ones that dose not have an error code)

#endif

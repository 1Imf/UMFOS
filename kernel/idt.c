#include "./kernel_root.h"

static struct idt_entry idt_table[256];
extern uint32_t idt_dir_table[32]; //!!!!If it's declared as a uint32_t *, it reads the tag "idt_dir_table" (declared on .rodata  in utiles_kernel_en_asm.s)
static struct idt_ptr idt_p;



struct idt_ptr * enable_idt(){
    idt_p.tamano = (sizeof(struct idt_entry) * 256) - 1;
    idt_p.ubicacion = (uint32_t) &idt_table;

    //llenar idt
    uint32_t dir;
    for (int i = 0; i<32; i++){
        dir  = (uint32_t) idt_dir_table[i]; //in asm with nasm macros
        idt_table[i].offset_l = dir & 0xffff;
        idt_table[i].offset_h = (dir >> 16) & 0xffff;

        idt_table[i].selector = 0x8; //the code segment descriptor on the GDT
        idt_table[i].zero_reservado = 0; //reserved
        idt_table[i].atributos = 0x8e; //the type (0x8 and 0xe concatenated): 1 (P) + 00 (Privilege level de kernel) + 0 (there is no storage segment) + 1110 (0xe, indicates that it is a 32-bit interrupt gate)
    }
    //PIC functions
    /*
    dir = (uint32_t *) {funciones nuevas};
    for (int i = 0; i<32; i++){
        dir  = (uint32_t) idt_dir_table[i];
        idt_table[i].offset_h = dir & 0xffff;
        idt_table[i].offset_l = (dir >> 16) & 0xffff;

        idt_table[i].selector = 0x8;
        idt_table[i].zero_reservado = 0;
        idt_table[i].atributos = 0x8e;
    }
    */
    
    return &idt_p;
}



//all the handlers
static const char * exc_msj[] = { //exception messages
    "\nDivision By Zero", //0
    "\nDebug",
    "\nNon-Maskable Interrupt",
    "\nBreakpoint",
    "\nInto Detected Overflow",
    "\nOut of Bounds", //5
    "\nInvalid Opcode",
    "\nNo Coprocessor", //or "Device Not Available"
    "\nDouble Fault",
    "\nCoprocessor Segment Overrun",
    "\nBad TSS", //10
    "\nSegment Not Present",
    "\nStack Fault",
    "\nGeneral Protection Fault",
    "\nPage Fault",
    "\nUnknown Interrupt", //reserved, //15
    "\nCoprocessor Fault", //or "x87 FPU Floating-Point Error"
    "\nAlignment Check",
    "\nMachine Check",
    "\nSIMD Floating Point Exception",
    "\nVirtualization Exception", //20
    "\nControl Protection Exception",
    "\nUnknown Interrupt", //reserved (22-27)
    "\nUnknown Interrupt", //reserved
    "\nUnknown Interrupt", //reserved
    "\nUnknown Interrupt", //reserved, //25
    "\nUnknown Interrupt", //reserved
    "\nUnknown Interrupt", //reserved (22-27)
    "\nHypervisor Injection Exception",
    "\nVMM Communication Exception",
    "\nSecurity Exception", //30
    "\nUnknown Interrupt" //reserved
};

void idt_cpu_handler(uint32_t exc, uint32_t codigo){
    //print the code of the exception
    str_print_VGA(exc_msj[exc], 0x4f);
}

//new PIC handlers

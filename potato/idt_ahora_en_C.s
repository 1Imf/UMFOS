;###En C mejor...###

;en 0x800, 256 * 8 antes del kernel (lo que ocupa)

global fault_divPor0 ;div por 0 o fuera de rango
global trap_debug ;breakpoints de instruccion/datos/(I/0), es fault o trap
global interrupt_NMI ;non-maskable interrupt (interrupcion no enmascarable)
global trap_bp ;break point
global trap_overflow
global fault_BR ;bound range exceeded
global fault_ud ;invalid opcode
global device_na ;not avaliable
global abort_df ;double fault
global fault_CopSegOverrun ;coprocesor segment overrun
global fault_TS ;invalid TSS (segmento de estado de tarea)
global fault_SNP ;segment not present
global fault_SSF ;Stack-segment fault
global fault_GPF ;general protection fault
global fault_PF ;page fault
;0xf esta reservado!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
global fault_FPexc ;floting-point exception
global fault_AC ;aligment check
global abort_MC ;machine check
global fault_SIMD_FPexc ;SIMF floating-point exception
global fault_VE ;virtualization exception
global fault_CPexc ;control protection exception
;0x16-0x1b reservados!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
global fault_HIexc ;hypervisor injectionexception
global fault_VCexc ;VMM communication exception
global fault_SE ;security exception
;0x1f reservado !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!

idt_table:
    

.LC0:
    .string "Hello World!"

.text
.globl main
.type main, @function

call _ZNSaIcEC1Ev
addl $16, %esp
subl $4, %esp
leal -9(%ebp), %eax
pushl %eax
pushl $.LC0
leal -36(%ebp), %eax
pushl %eax

_ZN8Greeting5greetEv:
.LFB1727:
    .cfi_startproc
    pushl %ebp
    .cfi_def_cfa_offset 8
    .cfi_offset 5, -8
    movl %esp, %ebp
    .cfi_def_cfa_register 5
    subl $8, %esp
    movl 8(%ebp), %eax
    subl $8, %esp
    pushl %eax
    pushl $_ZSt4cout
    call _ZStlsIcSt11char_traitsIcESaIcEERSt13basic_ostreamIT_T0_ES7_RKNS_t7__cxx1112basic_stringIS4_S5_T1_EE
    addl $16, %esp
    subl $8, %esp
    pushl $_ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_
    pushl %eax
    call _ZNSolsEPFRSoS_E
    addl $16, %esp
    nop
    leave
    .cfi_restore 5
    .cfi_def_cfa 4, 4
    ret
    .cfi_endproc
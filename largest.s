.data
    Numbers:
        .long 1
        .long 15
        .long 4
        .long 2
        .long 7
        .long 9
        .long 23
        .long 7
        .long 3
        .long 11
    Array_Length:
        .long 10
.section .text
    .global MaxVal

MaxVal:
    mov $0, %eax
    mov $0, %cl
    mov $Numbers, %esi
    L1:
        CMP (%esi), %eax
        CMOVS (%esi), %eax
        ADD $4, %esi
        INC %cl
        CMP Array_Length, %cl
        JNE L1 ##Returns Result in EAX For printing in C++
    ret
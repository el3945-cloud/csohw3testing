.globl sumOfPowers
sumOfPowers:
    push %rbp
    mov %rsp, %rbp

    mov $0, %eax        # sum
    mov $1, %ecx        # i = 1

Loop:
    cmp %edi, %ecx
    jg Done

    mov %ecx, %edx
    imul %ecx, %edx     # i*i
    add %edx, %eax

    inc %ecx
    jmp Loop

Done:
    pop %rbp
    ret
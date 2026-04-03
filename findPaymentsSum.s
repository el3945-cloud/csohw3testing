.globl findPaymentsSum
findPaymentsSum:
    push %rbp
    mov %rsp, %rbp

    mov $0, %eax
    mov $0, %ecx

    add $8, %rdi        # payments start

Loop:
    cmp %esi, %ecx
    jge Done

    mov (%rdi,%rcx,4), %edx
    add %edx, %eax

    inc %ecx
    jmp Loop

Done:
    pop %rbp
    ret
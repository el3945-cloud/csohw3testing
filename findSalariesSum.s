.globl findSalariesSum
findSalariesSum:
    push %rbp
    mov %rsp, %rbp

    mov $0, %eax
    mov $0, %ecx

Loop:
    cmp %esi, %ecx
    jge Done

    mov %ecx, %edx
    imul $12, %edx          # struct size = 12 bytes

    mov 8(%rdi,%rdx), %r8d  # salary
    add %r8d, %eax

    inc %ecx
    jmp Loop

Done:
    pop %rbp
    ret
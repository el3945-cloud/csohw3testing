.globl compareAges
compareAges:
    mov 4(%rdi), %eax
    mov 4(%rsi), %edx

    cmp %edx, %eax
    sete %al
    movzbl %al, %eax

    ret
# LeetCode 2120. Execution of All Suffix Instructions Staying in a Grid
# int *executeInstructions(int n, int *startPos, int startPosSize, char *s,
#                          int *returnSize)
# 对每个后缀起点分别模拟，一旦走出 n 乘 n 网格就停止并记录步数。
#
# System V AMD64 ABI: edi = n, rsi = startPos, edx = startPosSize,
#                     rcx = s, r8 = returnSize

    .text
    .globl  executeInstructions
    .type   executeInstructions, @function
executeInstructions:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13

    movl    %edi, %r13d             # n
    movl    (%rsi), %r11d           # start row
    movl    4(%rsi), %ebp           # start col
    movq    %rcx, %r10              # s
    leaq    exec_buffer(%rip), %r12

    xorl    %ebx, %ebx
.Lei_len_loop:
    cmpb    $0, (%r10,%rbx)
    je      .Lei_len_done
    incl    %ebx
    jmp     .Lei_len_loop
.Lei_len_done:
    movl    %ebx, (%r8)             # *returnSize = strlen(s)

    xorl    %esi, %esi              # suffix start
.Lei_outer:
    cmpl    %ebx, %esi
    jge     .Lei_done
    movl    %r11d, %eax             # row
    movl    %ebp, %edx              # col
    xorl    %ecx, %ecx              # executed steps
    movl    %esi, %edi              # instruction index
.Lei_inner:
    cmpl    %ebx, %edi
    jge     .Lei_store
    movzbl  (%r10,%rdi), %r8d
    cmpb    $76, %r8b               # 'L'
    je      .Lei_left
    cmpb    $82, %r8b               # 'R'
    je      .Lei_right
    cmpb    $85, %r8b               # 'U'
    je      .Lei_up
    incl    %eax                    # 'D'
    jmp     .Lei_check
.Lei_left:
    decl    %edx
    jmp     .Lei_check
.Lei_right:
    incl    %edx
    jmp     .Lei_check
.Lei_up:
    decl    %eax
.Lei_check:
    testl   %eax, %eax
    js      .Lei_store
    cmpl    %r13d, %eax
    jge     .Lei_store
    testl   %edx, %edx
    js      .Lei_store
    cmpl    %r13d, %edx
    jge     .Lei_store
    incl    %ecx
    incl    %edi
    jmp     .Lei_inner
.Lei_store:
    movl    %ecx, (%r12,%rsi,4)
    incl    %esi
    jmp     .Lei_outer

.Lei_done:
    movq    %r12, %rax
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   executeInstructions, .-executeInstructions

    .bss
    .align  4
exec_buffer:
    .zero   40020

    .section .note.GNU-stack,"",@progbits
# LeetCode 575. Distribute Candies
# int distributeCandies(int *candyType, int candyTypeSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = candyType, esi = size, 返回值 eax
# 答案为 min(不同种类数, n / 2)

    .text
    .globl  distributeCandies
    .type   distributeCandies, @function
distributeCandies:
    leaq    distribute_seen(%rip), %r8
    xorl    %eax, %eax
.Ldc2_zero:
    movb    $0, (%r8,%rax)
    incl    %eax
    cmpl    $200001, %eax
    jl      .Ldc2_zero
    xorl    %eax, %eax              # 下标
    xorl    %ecx, %ecx              # 不同种类数
.Ldc2_loop:
    cmpl    %esi, %eax
    jge     .Ldc2_calc
    movl    (%rdi,%rax,4), %edx
    addl    $100000, %edx           # 平移到非负下标
    cmpb    $0, (%r8,%rdx)
    jne     .Ldc2_skip
    movb    $1, (%r8,%rdx)
    incl    %ecx
.Ldc2_skip:
    incl    %eax
    jmp     .Ldc2_loop
.Ldc2_calc:
    movl    %esi, %eax
    shrl    $1, %eax
    cmpl    %eax, %ecx
    cmovl   %ecx, %eax
    ret
    .size   distributeCandies, .-distributeCandies

    .bss
distribute_seen:
    .zero   200001

    .section .note.GNU-stack,"",@progbits
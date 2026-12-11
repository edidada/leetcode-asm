# LeetCode 2575. Find the Divisibility Array of a String
# int *divisibilityArray(char *word, int m, int *returnSize)
# 逐位维护当前前缀对 m 的余数 rem：rem = (rem * 10 + digit) % m。
# rem 为 0 时该位置答案为 1，否则为 0。结果写入静态缓冲区。
#
# System V AMD64 ABI: rdi = word, esi = m, rdx = returnSize

    .text
    .globl  divisibilityArray
    .type   divisibilityArray, @function
divisibilityArray:
    pushq   %r12
    movq    %rdx, %r12              # returnSize
    leaq    dv_res(%rip), %r8
    xorl    %ecx, %ecx              # 下标
    xorl    %r9d, %r9d              # 余数
.Ldv_loop:
    movzbl  (%rdi,%rcx), %eax
    testb   %al, %al
    jz      .Ldv_done
    subl    $48, %eax               # '0'
    movq    %r9, %r10
    imulq   $10, %r10, %r10
    addq    %rax, %r10              # rem * 10 + digit
    movq    %r10, %rax
    xorl    %edx, %edx
    movl    %esi, %r11d             # m
    divq    %r11
    movq    %rdx, %r9               # 新余数
    xorl    %eax, %eax
    testq   %r9, %r9
    jnz     .Ldv_store
    movl    $1, %eax
.Ldv_store:
    movl    %eax, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Ldv_loop
.Ldv_done:
    movl    %ecx, (%r12)
    movq    %r8, %rax
    popq    %r12
    ret
    .size   divisibilityArray, .-divisibilityArray

    .bss
    .align  4
dv_res:
    .zero   400020

    .section .note.GNU-stack,"",@progbits
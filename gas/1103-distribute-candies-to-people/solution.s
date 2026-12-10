# LeetCode 1103. Distribute Candies to People
# int *distributeCandies(int candies, int num_people, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = candies, esi = num_people, rdx = returnSize
# 按 1,2,3,... 递增发放，剩余不足时全部给出；divl 取模映射到人

    .text
    .globl  distributeCandies
    .type   distributeCandies, @function
distributeCandies:
    pushq   %rbp
    leaq    dc_res(%rip), %r8
    movq    %rdx, %r9
    movl    %esi, (%r9)
    xorl    %ecx, %ecx
.Ldc_clr:
    cmpl    %esi, %ecx
    jge     .Ldc_clr_done
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Ldc_clr
.Ldc_clr_done:
    movl    %edi, %ebp              # 剩余糖果
    movl    $1, %r10d               # 本轮应发数量
    xorl    %ecx, %ecx              # 轮次
.Ldc_loop:
    testl   %ebp, %ebp
    jle     .Ldc_done
    movl    %r10d, %r11d
    cmpl    %ebp, %r11d
    jle     .Ldc_have_g
    movl    %ebp, %r11d             # 剩余不足则全给
.Ldc_have_g:
    movl    %ecx, %eax
    xorl    %edx, %edx
    divl    %esi
    addl    %r11d, (%r8,%rdx,4)     # 发给第 rdx 个人
    subl    %r11d, %ebp
    incl    %r10d
    incl    %ecx
    jmp     .Ldc_loop
.Ldc_done:
    movq    %r8, %rax
    popq    %rbp
    ret
    .size   distributeCandies, .-distributeCandies

    .bss
    .align  4
dc_res:
    .zero   4004

    .section .note.GNU-stack,"",@progbits
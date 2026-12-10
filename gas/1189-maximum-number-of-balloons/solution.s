# LeetCode 1189. Maximum Number of Balloons
# int maxNumberOfBalloons(char *text)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = text, 返回值 eax
# 统计字母频次，答案为 b、a、n 计数与 l、o 计数的一半中的最小值

    .text
    .globl  maxNumberOfBalloons
    .type   maxNumberOfBalloons, @function
maxNumberOfBalloons:
    leaq    mb_cnt(%rip), %r8
    xorl    %ecx, %ecx
.Lmb_clr:
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    cmpl    $128, %ecx
    jl      .Lmb_clr
    xorl    %ecx, %ecx
.Lmb_cnt:
    movzbl  (%rdi,%rcx), %eax
    testb   %al, %al
    jz      .Lmb_calc
    incl    (%r8,%rax,4)
    incl    %ecx
    jmp     .Lmb_cnt
.Lmb_calc:
    movl    392(%r8), %eax          # 'b'
    movl    388(%r8), %ecx          # 'a'
    cmpl    %eax, %ecx
    jge     .Lmb_min_a
    movl    %ecx, %eax
.Lmb_min_a:
    movl    440(%r8), %ecx          # 'n'
    cmpl    %eax, %ecx
    jge     .Lmb_min_n
    movl    %ecx, %eax
.Lmb_min_n:
    movl    432(%r8), %ecx          # 'l'
    shrl    $1, %ecx
    cmpl    %eax, %ecx
    jge     .Lmb_min_l
    movl    %ecx, %eax
.Lmb_min_l:
    movl    444(%r8), %ecx          # 'o'
    shrl    $1, %ecx
    cmpl    %eax, %ecx
    jge     .Lmb_done
    movl    %ecx, %eax
.Lmb_done:
    ret
    .size   maxNumberOfBalloons, .-maxNumberOfBalloons

    .bss
    .align  4
mb_cnt:
    .zero   512

    .section .note.GNU-stack,"",@progbits
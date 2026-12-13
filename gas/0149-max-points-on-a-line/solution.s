# LeetCode 149. Max Points on a Line
# int maxPoints(int **points, int pointsSize, int *pointsColSize)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# O(n^3)：枚举基准点对 (i,j) 求方向，再对每个 k 用叉积判定是否共线。

    .text
    .globl  maxPoints
    .type   maxPoints, @function
maxPoints:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    movq    %rdi, %r14
    movl    %esi, %r13d
    cmpl    $2, %r13d
    jg      .Lmp_go
    movl    %r13d, %eax
    jmp     .Lmp_ret
.Lmp_go:
    movl    $2, %r12d
    xorl    %ebx, %ebx
.Lmp_oi:
    cmpl    %r13d, %ebx
    jge     .Lmp_done
    leal    1(%rbx), %eax
    movl    %eax, %ebp
.Lmp_oj:
    cmpl    %r13d, %ebp
    jge     .Lmp_oin
    movq    (%r14,%rbx,8), %rax
    movl    (%rax), %ecx
    movl    4(%rax), %edx
    movq    (%r14,%rbp,8), %rsi
    movl    (%rsi), %r8d
    movl    4(%rsi), %r9d
    subl    %ecx, %r8d
    subl    %edx, %r9d
    subq    $32, %rsp
    movl    %ecx, (%rsp)
    movl    %edx, 4(%rsp)
    movl    %r8d, 8(%rsp)
    movl    %r9d, 12(%rsp)
    movl    $2, %r10d
    xorl    %r11d, %r11d
.Lmp_oki:
    cmpl    %r13d, %r11d
    jge     .Lmp_okid
    cmpl    %ebx, %r11d
    je      .Lmp_okn
    cmpl    %ebp, %r11d
    je      .Lmp_okn
    movq    (%r14,%r11,8), %rax
    movl    (%rax), %ecx
    subl    (%rsp), %ecx
    imull   12(%rsp), %ecx
    movl    4(%rax), %edx
    subl    4(%rsp), %edx
    imull   8(%rsp), %edx
    cmpl    %edx, %ecx
    jne     .Lmp_okn
    incl    %r10d
.Lmp_okn:
    incl    %r11d
    jmp     .Lmp_oki
.Lmp_okid:
    addq    $32, %rsp
    cmpl    %r12d, %r10d
    jle     .Lmp_ojn
    movl    %r10d, %r12d
.Lmp_ojn:
    incl    %ebp
    jmp     .Lmp_oj
.Lmp_oin:
    incl    %ebx
    jmp     .Lmp_oi
.Lmp_done:
    movl    %r12d, %eax
.Lmp_ret:
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   maxPoints, .-maxPoints

    .section .note.GNU-stack,"",@progbits
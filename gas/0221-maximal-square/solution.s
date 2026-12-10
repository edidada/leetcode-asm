# LeetCode 221. Maximal Square
# int maximalSquare(char **matrix, int rows, int cols)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = matrix, esi = rows, edx = cols
# 二维 DP（行跨度 128 int）：dp[i][j] = 1 + min(左上, 上, 左)

    .text
    .globl  maximalSquare
    .type   maximalSquare, @function
maximalSquare:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    movq    %rdi, %r13              # matrix
    leaq    ms_dp(%rip), %r11
    xorl    %eax, %eax
    movl    $16512, %ecx
    leaq    ms_dp(%rip), %rdi
.Lms_z:
    movl    %eax, (%rdi)
    addq    $4, %rdi
    decl    %ecx
    jnz     .Lms_z
    movq    %r13, %rdi
    xorl    %r9d, %r9d              # 最大边长
    movl    $1, %r12d               # i
.Lms_i:
    cmpl    %esi, %r12d
    jg      .Lms_done
    movl    %r12d, %eax
    decl    %eax
    movq    (%rdi,%rax,8), %r10     # 上一行
    movl    $1, %ecx                # j
.Lms_j:
    cmpl    %edx, %ecx
    jg      .Lms_next_i
    movzbl  -1(%r10,%rcx), %eax     # matrix[i-1][j-1]
    movl    %r12d, %ebx
    decl    %ebx
    shll    $7, %ebx
    addl    %ecx, %ebx              # 行跨度 128
    cmpl    $49, %eax               # '1'
    jne     .Lms_zero
    movl    -4(%r11,%rbx,4), %r8d   # 左上
    movl    (%r11,%rbx,4), %ebp     # 上
    movl    508(%r11,%rbx,4), %eax  # 左
    cmpl    %r8d, %ebp
    jle     .Lms_m1
    movl    %r8d, %ebp
.Lms_m1:
    cmpl    %ebp, %eax
    jle     .Lms_m2
    movl    %ebp, %eax
.Lms_m2:
    incl    %eax
    movl    %eax, 512(%r11,%rbx,4)
    cmpl    %r9d, %eax
    jle     .Lms_j_next
    movl    %eax, %r9d
    jmp     .Lms_j_next
.Lms_zero:
    movl    $0, 512(%r11,%rbx,4)
.Lms_j_next:
    incl    %ecx
    jmp     .Lms_j
.Lms_next_i:
    incl    %r12d
    jmp     .Lms_i
.Lms_done:
    movl    %r9d, %eax
    imull   %eax, %eax              # 返回面积
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   maximalSquare, .-maximalSquare

    .bss
    .align  16
ms_dp:
    .zero   66048

    .section .note.GNU-stack,"",@progbits
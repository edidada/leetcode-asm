# LeetCode 120. Triangle
# int minimumTotal(int **triangle, int rows)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = triangle, esi = rows
# 自底向上一维滚动 DP：dp[j] += min(dp[j], dp[j+1])

    .text
    .globl  minimumTotal
    .type   minimumTotal, @function
minimumTotal:
    leaq    tri_dp(%rip), %r8
    movl    %esi, %eax
    decl    %eax
    movl    %eax, %edx
    movq    (%rdi,%rdx,8), %rax     # 最后一行
    xorl    %ecx, %ecx
.Ltri_copy:
    cmpl    %esi, %ecx
    jge     .Ltri_rows
    movl    (%rax,%rcx,4), %r9d
    movl    %r9d, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Ltri_copy
.Ltri_rows:
    movl    %esi, %ecx
    subl    $2, %ecx                # 从倒数第二行开始
.Ltri_i:
    cmpl    $0, %ecx
    jl      .Ltri_done
    movq    (%rdi,%rcx,8), %r11     # 当前行
    xorl    %edx, %edx
.Ltri_j:
    cmpl    %ecx, %edx
    jg      .Ltri_next_i
    movl    (%r8,%rdx,4), %eax
    movl    %edx, %r9d
    incl    %r9d
    movl    (%r8,%r9,4), %r9d
    cmpl    %eax, %r9d
    jge     .Ltri_pick
    movl    %r9d, %eax
.Ltri_pick:
    movl    (%r11,%rdx,4), %r10d
    addl    %r10d, %eax
    movl    %eax, (%r8,%rdx,4)
    incl    %edx
    jmp     .Ltri_j
.Ltri_next_i:
    decl    %ecx
    jmp     .Ltri_i
.Ltri_done:
    movl    (%r8), %eax
    ret
    .size   minimumTotal, .-minimumTotal

    .bss
    .align  4
tri_dp:
    .zero   2048

    .section .note.GNU-stack,"",@progbits
# LeetCode 73. Set Matrix Zeroes
# void setZeroes(int **matrix, int m, int n)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = matrix, esi = m, edx = n
# 用首行首列做标记，另用两个标志位记录首行/首列本身是否清零

    .text
    .globl  setZeroes
    .type   setZeroes, @function
setZeroes:
    xorl    %r8d, %r8d              # 首行标志
    xorl    %r9d, %r9d              # 首列标志
    movq    (%rdi), %rax            # 第 0 行
    xorl    %ecx, %ecx
.Lsz_row0:
    cmpl    %edx, %ecx
    jge     .Lsz_col0_setup
    cmpl    $0, (%rax,%rcx,4)
    jne     .Lsz_row0_next
    movl    $1, %r8d
.Lsz_row0_next:
    incl    %ecx
    jmp     .Lsz_row0
.Lsz_col0_setup:
    xorl    %ecx, %ecx
.Lsz_col0:
    cmpl    %esi, %ecx
    jge     .Lsz_mark
    movq    (%rdi,%rcx,8), %r10
    cmpl    $0, (%r10)
    jne     .Lsz_col0_next
    movl    $1, %r9d
.Lsz_col0_next:
    incl    %ecx
    jmp     .Lsz_col0
.Lsz_mark:
    movl    $1, %ecx
.Lsz_mark_i:
    cmpl    %esi, %ecx
    jge     .Lsz_apply_rows
    movq    (%rdi,%rcx,8), %r10
    movl    $1, %r11d
.Lsz_mark_j:
    cmpl    %edx, %r11d
    jge     .Lsz_mark_i_next
    cmpl    $0, (%r10,%r11,4)
    jne     .Lsz_mark_j_next
    movq    (%rdi), %rax
    movl    $0, (%rax,%r11,4)       # 标记该列
    movl    $0, (%r10)              # 标记该行
.Lsz_mark_j_next:
    incl    %r11d
    jmp     .Lsz_mark_j
.Lsz_mark_i_next:
    incl    %ecx
    jmp     .Lsz_mark_i
.Lsz_apply_rows:
    movl    $1, %ecx
.Lsz_ai:
    cmpl    %esi, %ecx
    jge     .Lsz_apply_cols
    movq    (%rdi,%rcx,8), %r10
    cmpl    $0, (%r10)
    jne     .Lsz_ai_next
    xorl    %r11d, %r11d
.Lsz_zrow:
    cmpl    %edx, %r11d
    jge     .Lsz_ai_next
    movl    $0, (%r10,%r11,4)
    incl    %r11d
    jmp     .Lsz_zrow
.Lsz_ai_next:
    incl    %ecx
    jmp     .Lsz_ai
.Lsz_apply_cols:
    movl    $1, %ecx
.Lsz_ci:
    cmpl    %edx, %ecx
    jge     .Lsz_apply_first
    movq    (%rdi), %rax
    cmpl    $0, (%rax,%rcx,4)
    jne     .Lsz_ci_next
    xorl    %r11d, %r11d
.Lsz_zcol:
    cmpl    %esi, %r11d
    jge     .Lsz_ci_next
    movq    (%rdi,%r11,8), %r10
    movl    $0, (%r10,%rcx,4)
    incl    %r11d
    jmp     .Lsz_zcol
.Lsz_ci_next:
    incl    %ecx
    jmp     .Lsz_ci
.Lsz_apply_first:
    testl   %r8d, %r8d
    jz      .Lsz_first_col
    movq    (%rdi), %rax
    xorl    %ecx, %ecx
.Lsz_zr0:
    cmpl    %edx, %ecx
    jge     .Lsz_first_col
    movl    $0, (%rax,%rcx,4)
    incl    %ecx
    jmp     .Lsz_zr0
.Lsz_first_col:
    testl   %r9d, %r9d
    jz      .Lsz_done
    xorl    %ecx, %ecx
.Lsz_zc0:
    cmpl    %esi, %ecx
    jge     .Lsz_done
    movq    (%rdi,%rcx,8), %r10
    movl    $0, (%r10)
    incl    %ecx
    jmp     .Lsz_zc0
.Lsz_done:
    ret
    .size   setZeroes, .-setZeroes

    .section .note.GNU-stack,"",@progbits
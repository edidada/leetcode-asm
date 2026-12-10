# LeetCode 1672. Richest Customer Wealth
# int maximumWealth(int **accounts, int accountsSize, int *accountsColSize)
# 逐行求和，维护最大值。
#
# System V AMD64 ABI: rdi = accounts, esi = accountsSize, rdx = accountsColSize

    .text
    .globl  maximumWealth
    .type   maximumWealth, @function
maximumWealth:
    xorl    %eax, %eax              # best
    xorl    %ecx, %ecx              # row index

.Lmw_outer:
    cmpl    %esi, %ecx
    jge     .Lmw_done
    movq    (%rdi,%rcx,8), %r8      # row pointer
    movl    (%rdx,%rcx,4), %r9d     # column count
    xorl    %r10d, %r10d            # row sum
    xorl    %r11d, %r11d            # column index

.Lmw_inner:
    cmpl    %r9d, %r11d
    jge     .Lmw_row_done
    addl    (%r8,%r11,4), %r10d
    incl    %r11d
    jmp     .Lmw_inner

.Lmw_row_done:
    cmpl    %r10d, %eax
    cmovl   %r10d, %eax
    incl    %ecx
    jmp     .Lmw_outer

.Lmw_done:
    ret
    .size   maximumWealth, .-maximumWealth

    .section .note.GNU-stack,"",@progbits
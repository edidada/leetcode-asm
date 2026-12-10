# LeetCode 868. Binary Gap
# int binaryGap(int n)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = n, 返回值 eax
# 逐位扫描二进制表示，记录上一个 1 的下标并更新最大间距

    .text
    .globl  binaryGap
    .type   binaryGap, @function
binaryGap:
    xorl    %eax, %eax              # 最大间距
    movl    $-1, %ecx               # 上一个 1 的位置
    xorl    %edx, %edx              # 当前位下标
.Lbg_loop:
    testl   %edi, %edi
    jz      .Lbg_done
    testl   $1, %edi
    jz      .Lbg_next
    cmpl    $0, %ecx
    jl      .Lbg_first
    movl    %edx, %r8d
    subl    %ecx, %r8d
    cmpl    %eax, %r8d
    jle     .Lbg_first
    movl    %r8d, %eax
.Lbg_first:
    movl    %edx, %ecx
.Lbg_next:
    shrl    $1, %edi
    incl    %edx
    jmp     .Lbg_loop
.Lbg_done:
    ret
    .size   binaryGap, .-binaryGap

    .section .note.GNU-stack,"",@progbits
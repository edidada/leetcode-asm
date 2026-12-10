# LeetCode 2125. Number of Laser Beams in a Bank
# int numberOfBeams(char **bank, int bankSize)
# 逐行统计 1 的个数；每个非空行与上一个非空行的数量相乘后累加。
#
# System V AMD64 ABI: rdi = bank, esi = bankSize

    .text
    .globl  numberOfBeams
    .type   numberOfBeams, @function
numberOfBeams:
    xorl    %eax, %eax              # total（64 位累加）
    xorl    %r8d, %r8d              # previous non-empty row count
    xorl    %ecx, %ecx              # row index
.Lnb_outer:
    cmpl    %esi, %ecx
    jge     .Lnb_done
    movq    (%rdi,%rcx,8), %r9      # row string
    xorl    %edx, %edx              # count of 1
.Lnb_inner:
    movb    (%r9), %r10b
    testb   %r10b, %r10b
    jz      .Lnb_row_done
    cmpb    $49, %r10b              # '1'
    jne     .Lnb_skip
    incl    %edx
.Lnb_skip:
    incq    %r9
    jmp     .Lnb_inner
.Lnb_row_done:
    testl   %edx, %edx
    jz      .Lnb_next
    movl    %r8d, %r10d
    imulq   %rdx, %r10              # prev * count
    addq    %r10, %rax
    movl    %edx, %r8d
.Lnb_next:
    incl    %ecx
    jmp     .Lnb_outer
.Lnb_done:
    ret
    .size   numberOfBeams, .-numberOfBeams

    .section .note.GNU-stack,"",@progbits
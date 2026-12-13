# LeetCode 801. Minimum Swaps To Make Sequences Increasing
# int minSwap(int *nums1, int nums1Size, int *nums2, int nums2Size)
# GAS (AT&T syntax) / System V AMD64 ABI

    .text
    .globl  minSwap
    .type   minSwap, @function
minSwap:
    xorl    %ebx, %ebx
    movl    $1, %r11d
    movl    $1, %ecx
.Lsw_loop:
    cmpl    %edx, %ecx
    jge     .Lsw_done
    movl    $0x7fffffff, %r10d
    movl    -4(%rdi,%rcx,4), %eax
    cmpl    (%rdi,%rcx,4), %eax
    jge     .Lsw_noc1
    movl    -4(%rsi,%rcx,4), %r8d
    cmpl    (%rsi,%rcx,4), %r8d
    jge     .Lsw_noc1
    leal    1(%r11), %r9d
    cmpl    %r9d, %ebx
    jg      .Lsw_k1
    movl    %ebx, %r9d
.Lsw_k1:
    movl    %r9d, %r10d
.Lsw_noc1:
    movl    $0x7fffffff, %r8d
    movl    -4(%rdi,%rcx,4), %eax
    cmpl    (%rsi,%rcx,4), %eax
    jge     .Lsw_noc2
    movl    -4(%rsi,%rcx,4), %eax
    cmpl    (%rdi,%rcx,4), %eax
    jge     .Lsw_noc2
    leal    1(%rbx), %r9d
    cmpl    %r9d, %r11d
    jg      .Lsw_k2
    movl    %r11d, %r9d
.Lsw_k2:
    movl    %r9d, %r8d
.Lsw_noc2:
    movl    %r8d, %r11d
    movl    %r10d, %ebx
    incl    %ecx
    jmp     .Lsw_loop
.Lsw_done:
    cmpl    %r11d, %ebx
    jle     .Lsw_r
    movl    %r11d, %ebx
.Lsw_r:
    movl    %ebx, %eax
    ret
    .size   minSwap, .-minSwap

    .section .note.GNU-stack,"",@progbits

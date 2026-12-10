# LeetCode 137. Single Number II
# int singleNumber2(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = n
# 对 32 个二进制位分别计数，模 3 余 1 的位置即为答案

    .text
    .globl  singleNumber2
    .type   singleNumber2, @function
singleNumber2:
    leaq    sn_bits(%rip), %r8
    xorl    %ecx, %ecx
.Lsn_zero:
    cmpl    $32, %ecx
    jge     .Lsn_count_setup
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lsn_zero
.Lsn_count_setup:
    xorl    %ecx, %ecx
.Lsn_number:
    cmpl    %esi, %ecx
    jge     .Lsn_build
    movl    (%rdi,%rcx,4), %edx
    xorl    %r9d, %r9d
.Lsn_bit:
    cmpl    $32, %r9d
    jge     .Lsn_next_num
    btl     %r9d, %edx
    jnc     .Lsn_bit_next
    incl    (%r8,%r9,4)
.Lsn_bit_next:
    incl    %r9d
    jmp     .Lsn_bit
.Lsn_next_num:
    incl    %ecx
    jmp     .Lsn_number
.Lsn_build:
    xorl    %r10d, %r10d
    xorl    %r9d, %r9d
.Lsn_res:
    cmpl    $32, %r9d
    jge     .Lsn_done
    movl    (%r8,%r9,4), %eax
    xorl    %edx, %edx
    movl    $3, %ecx
    divl    %ecx
    testl   %edx, %edx
    jz      .Lsn_res_next
    btsl    %r9d, %r10d
.Lsn_res_next:
    incl    %r9d
    jmp     .Lsn_res
.Lsn_done:
    movl    %r10d, %eax
    ret
    .size   singleNumber2, .-singleNumber2

    .bss
    .align  4
sn_bits:
    .zero   128

    .section .note.GNU-stack,"",@progbits
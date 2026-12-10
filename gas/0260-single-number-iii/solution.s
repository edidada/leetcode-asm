# LeetCode 260. Single Number III
# int *singleNumber(int *nums, int numsSize, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize, rdx = returnSize
# 全体异或后取最低有效位分组，两组分别异或得到两个孤立数

    .text
    .globl  singleNumber
    .type   singleNumber, @function
singleNumber:
    movq    %rdx, %r11              # returnSize
    xorl    %eax, %eax
    xorl    %ecx, %ecx
.Lsn3_xor_all:
    cmpl    %esi, %ecx
    jge     .Lsn3_got_xor
    xorl    (%rdi,%rcx,4), %eax
    incl    %ecx
    jmp     .Lsn3_xor_all
.Lsn3_got_xor:
    movl    %eax, %edx
    negl    %edx
    andl    %eax, %edx              # 最低有效位
    xorl    %r8d, %r8d
    xorl    %r9d, %r9d
    xorl    %ecx, %ecx
.Lsn3_part:
    cmpl    %esi, %ecx
    jge     .Lsn3_out
    movl    (%rdi,%rcx,4), %r10d
    testl   %edx, %r10d
    jz      .Lsn3_bucket_b
    xorl    %r10d, %r8d
    jmp     .Lsn3_next
.Lsn3_bucket_b:
    xorl    %r10d, %r9d
.Lsn3_next:
    incl    %ecx
    jmp     .Lsn3_part
.Lsn3_out:
    leaq    sn_res(%rip), %rax
    movl    %r8d, (%rax)
    movl    %r9d, 4(%rax)
    movl    $2, (%r11)
    ret
    .size   singleNumber, .-singleNumber

    .bss
    .align  4
sn_res:
    .zero   8

    .section .note.GNU-stack,"",@progbits
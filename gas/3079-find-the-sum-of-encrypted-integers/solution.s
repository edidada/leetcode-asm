# LeetCode 3079. Find the Sum of Encrypted Integers
# int sumOfEncryptedInt(int *nums, int numsSize)
# 对每个数求出最大数位和位数，用最大数位重复构成加密值并累加。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  sumOfEncryptedInt
    .type   sumOfEncryptedInt, @function
sumOfEncryptedInt:
    pushq   %r12
    xorl    %r12d, %r12d            # total = 0
    xorl    %ecx, %ecx              # i = 0

.Lsoe_outer:
    cmpl    %esi, %ecx
    jge     .Lsoe_done
    movl    (%rdi,%rcx,4), %r8d     # x
    xorl    %r9d, %r9d              # 最大数位
    xorl    %r10d, %r10d            # 位数
    testl   %r8d, %r8d
    jz      .Lsoe_next
    movl    $10, %r11d

.Lsoe_conv:
    movl    %r8d, %eax
    xorl    %edx, %edx
    divl    %r11d                   # eax = x / 10, edx = x % 10
    movl    %eax, %r8d
    cmpl    %r9d, %edx
    jle     .Lsoe_skip_max
    movl    %edx, %r9d
.Lsoe_skip_max:
    incl    %r10d
    testl   %r8d, %r8d
    jnz     .Lsoe_conv

    xorl    %eax, %eax              # 加密后的值
.Lsoe_build:
    testl   %r10d, %r10d
    jz      .Lsoe_add
    imull   $10, %eax
    addl    %r9d, %eax
    decl    %r10d
    jmp     .Lsoe_build

.Lsoe_add:
    addl    %eax, %r12d

.Lsoe_next:
    incl    %ecx
    jmp     .Lsoe_outer

.Lsoe_done:
    movl    %r12d, %eax
    popq    %r12
    ret
    .size   sumOfEncryptedInt, .-sumOfEncryptedInt

    .section .note.GNU-stack,"",@progbits
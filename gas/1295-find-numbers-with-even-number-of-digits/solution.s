# LeetCode 1295. Find Numbers with Even Number of Digits
# int findNumbers(int *nums, int numsSize)
# 对每个数用除以 10 的方式统计位数，位数为偶数则答案加一。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  findNumbers
    .type   findNumbers, @function
findNumbers:
    xorl    %r8d, %r8d              # 结果
    xorl    %ecx, %ecx              # 下标
.Lfn_outer:
    cmpl    %esi, %ecx
    jge     .Lfn_done
    movl    (%rdi,%rcx,4), %eax
    xorl    %r11d, %r11d            # 位数
.Lfn_digits:
    incl    %r11d
    xorl    %edx, %edx
    movl    $10, %r10d
    divl    %r10d
    testl   %eax, %eax
    jnz     .Lfn_digits
    testl   $1, %r11d
    jnz     .Lfn_next
    incl    %r8d
.Lfn_next:
    incl    %ecx
    jmp     .Lfn_outer
.Lfn_done:
    movl    %r8d, %eax
    ret
    .size   findNumbers, .-findNumbers

    .section .note.GNU-stack,"",@progbits
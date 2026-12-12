# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3300. Minimum Element After Replacement With Digit Sum
    # int minElement(int *nums, int numsSize)
    # 对每个元素求各位数字之和，取其中的最小值。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax
    .text
    .globl minElement
minElement:
    movl $2147483647, %r10d  # best = INT_MAX
    xorl %r8d, %r8d  # i = 0
    movl $10, %ecx  # 十进制除数
.LminElementloop:
    cmpl %esi, %r8d
    jge .LminElementdone
    movl (%rdi,%r8,4), %r9d  # n = nums[i]
    xorl %r11d, %r11d  # sum = 0
.LminElementdigits:
    testl %r9d, %r9d
    jle .LminElementdigit_done
    movl %r9d, %eax
    xorl %edx, %edx
    divl %ecx  # eax = n / 10, edx = n % 10
    addl %edx, %r11d
    movl %eax, %r9d
    jmp .LminElementdigits
.LminElementdigit_done:
    cmpl %r10d, %r11d
    cmovll %r11d, %r10d  # best = min(best, sum)
    incl %r8d
    jmp .LminElementloop
.LminElementdone:
    movl %r10d, %eax
    ret
    .section .note.GNU-stack,"",@progbits


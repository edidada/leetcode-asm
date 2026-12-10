# LeetCode 1913. Maximum Product Difference Between Two Pairs
# int maxProductDifference(int *nums, int numsSize)
# 答案 = 最大的两个数之积 - 最小的两个数之积，一遍扫描维护这四个数。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  maxProductDifference
    .type   maxProductDifference, @function
maxProductDifference:
    movl    (%rdi), %r8d            # max1
    xorl    %r9d, %r9d              # max2
    movl    $0x7fffffff, %r10d      # min1
    movl    $0x7fffffff, %r11d      # min2
    xorl    %ecx, %ecx

.Lmp_loop:
    cmpl    %esi, %ecx
    jge     .Lmp_done
    movl    (%rdi,%rcx,4), %eax

    cmpl    %r8d, %eax
    jle     .Lmp_try_max2
    movl    %r8d, %r9d
    movl    %eax, %r8d
    jmp     .Lmp_mins

.Lmp_try_max2:
    cmpl    %r9d, %eax
    jle     .Lmp_mins
    movl    %eax, %r9d

.Lmp_mins:
    cmpl    %r10d, %eax
    jge     .Lmp_try_min2
    movl    %r10d, %r11d
    movl    %eax, %r10d
    jmp     .Lmp_next

.Lmp_try_min2:
    cmpl    %r11d, %eax
    jge     .Lmp_next
    movl    %eax, %r11d

.Lmp_next:
    incl    %ecx
    jmp     .Lmp_loop

.Lmp_done:
    movl    %r8d, %eax
    imull   %r9d, %eax              # max1 * max2
    movl    %r10d, %ecx
    imull   %r11d, %ecx             # min1 * min2
    subl    %ecx, %eax
    ret
    .size   maxProductDifference, .-maxProductDifference

    .section .note.GNU-stack,"",@progbits
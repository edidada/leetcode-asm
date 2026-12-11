# LeetCode 2656. Maximum Sum With Exactly K Elements
# int maximizeSum(int *nums, int numsSize, int k)
# 每次选当前最大值并把它加一，最大和 = max * k + k*(k-1)/2。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, 返回值 eax

    .text
    .globl  maximizeSum
    .type   maximizeSum, @function
maximizeSum:
    movl    (%rdi), %r8d            # 最大值
    movl    $1, %ecx
.Lms_find_max:
    cmpl    %esi, %ecx
    jge     .Lms_found
    movl    (%rdi,%rcx,4), %eax
    cmpl    %r8d, %eax
    jle     .Lms_next
    movl    %eax, %r8d
.Lms_next:
    incl    %ecx
    jmp     .Lms_find_max

.Lms_found:
    imull   %edx, %r8d              # max * k
    movl    %edx, %eax
    decl    %eax
    imull   %edx, %eax              # k * (k - 1)
    sarl    $1, %eax                # / 2
    addl    %r8d, %eax
    ret
    .size   maximizeSum, .-maximizeSum

    .section .note.GNU-stack,"",@progbits
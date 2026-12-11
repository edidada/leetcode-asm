# LeetCode 3012. Minimize Length of Array Using Operations
# int minimumArrayLength(int *nums, int numsSize)
# 设最小值为 mi。若存在元素不是 mi 的倍数，可以造出比 mi 更小的正数，
# 最终消到只剩一个元素；否则所有元素都是 mi 的倍数，统计 mi 的个数，
# 两两配对后剩下 ceil(cnt / 2) 个。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  minimumArrayLength
    .type   minimumArrayLength, @function
minimumArrayLength:
    movl    (%rdi), %r8d            # mi
    movl    $1, %ecx
.Lmal_min_loop:
    cmpl    %esi, %ecx
    jge     .Lmal_min_done
    movl    (%rdi,%rcx,4), %eax
    cmpl    %r8d, %eax
    jge     .Lmal_min_next
    movl    %eax, %r8d
.Lmal_min_next:
    incl    %ecx
    jmp     .Lmal_min_loop
.Lmal_min_done:
    xorl    %r9d, %r9d              # mi 的个数
    xorl    %ecx, %ecx
.Lmal_check_loop:
    cmpl    %esi, %ecx
    jge     .Lmal_check_done
    movl    (%rdi,%rcx,4), %r10d
    movl    %r10d, %eax
    xorl    %edx, %edx
    divl    %r8d
    testl   %edx, %edx
    jnz     .Lmal_one
    cmpl    %r8d, %r10d
    jne     .Lmal_not_equal
    incl    %r9d
.Lmal_not_equal:
    incl    %ecx
    jmp     .Lmal_check_loop
.Lmal_one:
    movl    $1, %eax
    ret
.Lmal_check_done:
    leal    1(%r9), %eax
    shrl    $1, %eax
    ret
    .size   minimumArrayLength, .-minimumArrayLength

    .section .note.GNU-stack,"",@progbits
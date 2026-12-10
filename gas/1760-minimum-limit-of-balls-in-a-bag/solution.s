# LeetCode 1760. Minimum Limit of Balls in a Bag
# int minimumSize(int *nums, int numsSize, int maxOperations)
# 二分答案：对候选上限 limit，装满大小为 x 的袋子需要 (x-1)/limit 次操作。
# 若总操作数不超过 maxOperations，则答案可以更小。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = maxOperations

    .text
    .globl  minimumSize
    .type   minimumSize, @function
minimumSize:
    pushq   %rbx
    movl    %edx, %r11d             # maxOperations
    xorl    %r8d, %r8d              # hi = max(nums)
    xorl    %ecx, %ecx

.Lms_max:
    cmpl    %esi, %ecx
    jge     .Lms_bs_init
    movl    (%rdi,%rcx,4), %eax
    cmpl    %r8d, %eax
    jle     .Lms_max_next
    movl    %eax, %r8d
.Lms_max_next:
    incl    %ecx
    jmp     .Lms_max

.Lms_bs_init:
    movl    $1, %ebx                # lo = 1

.Lms_bs:
    cmpl    %r8d, %ebx
    jge     .Lms_bs_done
    movl    %ebx, %r10d
    addl    %r8d, %r10d
    shrl    $1, %r10d               # mid
    xorl    %r9d, %r9d              # operations
    xorl    %ecx, %ecx

.Lms_count:
    cmpl    %esi, %ecx
    jge     .Lms_check
    movl    (%rdi,%rcx,4), %eax
    decl    %eax
    xorl    %edx, %edx
    divl    %r10d
    addl    %eax, %r9d
    incl    %ecx
    jmp     .Lms_count

.Lms_check:
    cmpl    %r11d, %r9d
    jle     .Lms_shrink
    movl    %r10d, %ebx
    incl    %ebx
    jmp     .Lms_bs

.Lms_shrink:
    movl    %r10d, %r8d
    jmp     .Lms_bs

.Lms_bs_done:
    movl    %ebx, %eax
    popq    %rbx
    ret
    .size   minimumSize, .-minimumSize

    .section .note.GNU-stack,"",@progbits
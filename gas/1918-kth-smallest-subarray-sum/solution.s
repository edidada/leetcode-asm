# LeetCode 1918. Kth Smallest Subarray Sum
# int kthSmallestSubarraySum(int *nums, int numsSize, int k)
# 二分答案：对候选和 mid，用滑动窗口统计和不超过 mid 的子数组个数。
# 若个数不小于 k，说明第 k 小的和不超过 mid，收缩上界；否则增大下界。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, 返回值 eax

    .text
    .globl  kthSmallestSubarraySum
    .type   kthSmallestSubarraySum, @function
kthSmallestSubarraySum:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %rbx              # nums
    movl    %esi, %r12d             # n
    movslq  %edx, %r13              # k

    # lo = 最小元素, hi = 所有元素之和
    movslq  (%rbx), %r14
    xorl    %r15d, %r15d
    xorl    %ecx, %ecx
.Lks_sum_loop:
    cmpl    %r12d, %ecx
    jge     .Lks_search
    movslq  (%rbx,%rcx,4), %rax
    addq    %rax, %r15
    cmpq    %r14, %rax
    jge     .Lks_sum_next
    movq    %rax, %r14
.Lks_sum_next:
    incl    %ecx
    jmp     .Lks_sum_loop

.Lks_search:
    cmpq    %r15, %r14
    jge     .Lks_found
    movq    %r15, %rax
    subq    %r14, %rax
    shrq    $1, %rax
    addq    %r14, %rax
    movq    %rax, %r8               # mid

    # 统计和不大于 mid 的子数组个数
    xorl    %r9d, %r9d              # count
    xorl    %r10d, %r10d            # window sum
    xorl    %ecx, %ecx              # left
    xorl    %edx, %edx              # right
.Lks_count_loop:
    cmpl    %r12d, %edx
    jge     .Lks_count_done
    movslq  (%rbx,%rdx,4), %rax
    addq    %rax, %r10
.Lks_window:
    cmpq    %r8, %r10
    jle     .Lks_window_ok
    movslq  (%rbx,%rcx,4), %rax
    subq    %rax, %r10
    incl    %ecx
    jmp     .Lks_window
.Lks_window_ok:
    movl    %edx, %eax
    subl    %ecx, %eax
    incl    %eax                    # right - left + 1
    addq    %rax, %r9
    incl    %edx
    jmp     .Lks_count_loop

.Lks_count_done:
    cmpq    %r13, %r9
    jge     .Lks_shrink
    leaq    1(%r8), %r14            # lo = mid + 1
    jmp     .Lks_search
.Lks_shrink:
    movq    %r8, %r15               # hi = mid
    jmp     .Lks_search

.Lks_found:
    movl    %r14d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   kthSmallestSubarraySum, .-kthSmallestSubarraySum

    .section .note.GNU-stack,"",@progbits
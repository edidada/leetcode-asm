# LeetCode 2461. Maximum Sum of Distinct Subarrays With Length K
# long long maximumSubarraySum(int *nums, int numsSize, int k)
# 滑动窗口：维护窗口和与窗口内不同元素个数。窗口长度恰好为 k 且
# 不同元素个数也为 k 时更新答案。窗口收缩时同步清空计数，保证可重复调用。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, 返回值 rax

    .text
    .globl  maximumSubarraySum
    .type   maximumSubarraySum, @function
maximumSubarraySum:
    pushq   %rbx
    movl    %edx, %ebx              # k
    leaq    mss_counts(%rip), %r10
    xorl    %eax, %eax              # tail / i
    xorl    %ecx, %ecx              # head
    xorl    %r8d, %r8d              # window sum
    xorl    %r9d, %r9d              # distinct count
    movq    $-1, %r11               # best sum

.Lmss_loop:
    cmpl    %esi, %eax
    jge     .Lmss_cleanup
    movl    (%rdi,%rax,4), %edx
    addq    %rdx, %r8
    cmpl    $0, (%r10,%rdx,4)
    jne     .Lmss_seen
    incl    %r9d
.Lmss_seen:
    incl    (%r10,%rdx,4)
    incl    %eax

.Lmss_shrink:
    movl    %eax, %edx
    subl    %ecx, %edx              # window size
    cmpl    %ebx, %edx
    jle     .Lmss_check
    movl    (%rdi,%rcx,4), %edx
    subq    %rdx, %r8
    decl    (%r10,%rdx,4)
    jnz     .Lmss_shrunk
    decl    %r9d
.Lmss_shrunk:
    incl    %ecx
    jmp     .Lmss_shrink

.Lmss_check:
    cmpl    %ebx, %edx
    jne     .Lmss_loop
    cmpl    %ebx, %r9d
    jne     .Lmss_loop
    cmpq    %r11, %r8
    jle     .Lmss_loop
    movq    %r8, %r11
    jmp     .Lmss_loop

.Lmss_cleanup:
    cmpl    %eax, %ecx
    jge     .Lmss_finish
    movl    (%rdi,%rcx,4), %edx
    decl    (%r10,%rdx,4)
    incl    %ecx
    jmp     .Lmss_cleanup

.Lmss_finish:
    movq    %r11, %rax
    cmpq    $-1, %r11
    jne     .Lmss_ret
    xorl    %eax, %eax
.Lmss_ret:
    popq    %rbx
    ret
    .size   maximumSubarraySum, .-maximumSubarraySum

    .bss
    .align  4
mss_counts:
    .zero   400008

    .section .note.GNU-stack,"",@progbits
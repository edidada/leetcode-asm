# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1438. Longest Continuous Subarray With Absolute Diff <= Limit
    # int longestSubarray(int* nums, int numsSize, int limit)
    #
    # 滑动窗口 + 两个单调队列（一个维护最大值下标、一个维护最小值下标）。
    .bss
mxq38:
    .zero 100005 * 4
mnq38:
    .zero 100005 * 4
    .text
    .globl longestSubarray
longestSubarray:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $32, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movl %edx, %r13d
    leaq mxq38(%rip), %r14
    leaq mnq38(%rip), %r15
    movl $0, (%rsp)  # maxhead
    movl $0, 4(%rsp)  # maxtail
    movl $0, 8(%rsp)  # minhead
    movl $0, 12(%rsp)  # mintail
    movl $0, 16(%rsp)  # l
    movl $0, 20(%rsp)  # ans
    xorl %ecx, %ecx  # r
.LlongestSubarrayl:
    cmpl %r12d, %ecx
    jge .LlongestSubarraydn
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %r8d  # nums[r]
    # 维护最大单调队列
.LlongestSubarraypb1:
    movl 4(%rsp), %edx
    cmpl (%rsp), %edx
    jle .LlongestSubarraypb1d
    decl %edx
    movslq %edx, %rax
    movl (%r14,%rax,4), %eax
    movslq %eax, %rax
    movl (%rbx,%rax,4), %edi
    cmpl %r8d, %edi
    jg .LlongestSubarraypb1d
    decl 4(%rsp)
    jmp .LlongestSubarraypb1
.LlongestSubarraypb1d:
    movslq 4(%rsp), %rax
    movl %ecx, (%r14,%rax,4)
    incl 4(%rsp)
    # 维护最小单调队列
.LlongestSubarraypb2:
    movl 12(%rsp), %edx
    cmpl 8(%rsp), %edx
    jle .LlongestSubarraypb2d
    decl %edx
    movslq %edx, %rax
    movl (%r15,%rax,4), %eax
    movslq %eax, %rax
    movl (%rbx,%rax,4), %edi
    cmpl %r8d, %edi
    jl .LlongestSubarraypb2d
    decl 12(%rsp)
    jmp .LlongestSubarraypb2
.LlongestSubarraypb2d:
    movslq 12(%rsp), %rax
    movl %ecx, (%r15,%rax,4)
    incl 12(%rsp)
    # 收缩窗口
.LlongestSubarraysh:
    movl 4(%rsp), %eax
    cmpl %eax, (%rsp)
    jge .LlongestSubarrayshd
    movslq (%rsp), %rax
    movl (%r14,%rax,4), %eax
    movslq %eax, %rax
    movl (%rbx,%rax,4), %r9d
    movslq 8(%rsp), %rax
    movl (%r15,%rax,4), %eax
    movslq %eax, %rax
    movl (%rbx,%rax,4), %r10d
    subl %r10d, %r9d
    cmpl %r13d, %r9d
    jle .LlongestSubarrayshd
    movl 16(%rsp), %edx
    incl %edx
    movl %edx, 16(%rsp)
    # 弹出过期下标
.LlongestSubarraysh1:
    movl (%rsp), %eax
    cmpl 4(%rsp), %eax
    jge .LlongestSubarraysh2
    movslq %eax, %rax
    movl (%r14,%rax,4), %eax
    cmpl %edx, %eax
    jge .LlongestSubarraysh2
    incl (%rsp)
    jmp .LlongestSubarraysh1
.LlongestSubarraysh2:
    movl 8(%rsp), %eax
    cmpl 12(%rsp), %eax
    jge .LlongestSubarraysh
    movslq %eax, %rax
    movl (%r15,%rax,4), %eax
    cmpl %edx, %eax
    jge .LlongestSubarraysh
    incl 8(%rsp)
    jmp .LlongestSubarraysh2
.LlongestSubarrayshd:
    movl %ecx, %eax
    subl 16(%rsp), %eax
    incl %eax
    cmpl 20(%rsp), %eax
    jle .LlongestSubarraynx
    movl %eax, 20(%rsp)
.LlongestSubarraynx:
    incl %ecx
    jmp .LlongestSubarrayl
.LlongestSubarraydn:
    movl 20(%rsp), %eax
    addq $32, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


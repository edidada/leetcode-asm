# LeetCode 2541. Minimum Operations to Make Array Equal II
# long long minOperations(int *nums1, int nums1Size,
#                        int *nums2, int nums2Size, int k)
# 令 diff[i] = nums1[i] - nums2[i]。一次操作让一个元素 +k、另一个 -k，
# 因此每个 diff 必须能被 k 整除，且 diff 总和必须为 0。
# 答案 = 正 diff 之和 / k。k == 0 时两个数组必须完全相同。
#
# System V AMD64 ABI: rdi = nums1, esi = nums1Size, rdx = nums2,
#                     ecx = nums2Size, r8d = k, 返回值 rax

    .text
    .globl  minOperations
    .type   minOperations, @function
minOperations:
    cmpl    %ecx, %esi
    jne     .Lmo_fail
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movq    %rdx, %r13
    movl    %esi, %r14d
    movl    %r8d, %r15d             # k
    xorl    %ebx, %ebx              # 正 diff 之和
    xorl    %ebp, %ebp              # diff 总和
    testl   %r15d, %r15d
    je      .Lmo_zero_k

    testl   %r14d, %r14d
    jle     .Lmo_loopend
    xorl    %ecx, %ecx
.Lmo_loop:
    movl    (%r12,%rcx,4), %eax
    subl    (%r13,%rcx,4), %eax
    movslq  %eax, %r8
    movq    %r8, %rax
    cqto
    idivq   %r15                    # rdx = diff % k
    testq   %rdx, %rdx
    jne     .Lmo_fail_pop
    addq    %r8, %rbp
    testq   %r8, %r8
    jle     .Lmo_next
    addq    %r8, %rbx
.Lmo_next:
    incl    %ecx
    cmpl    %r14d, %ecx
    jl      .Lmo_loop
.Lmo_loopend:
    testq   %rbp, %rbp
    jne     .Lmo_fail_pop
    movq    %rbx, %rax
    cqto
    idivq   %r15                    # 答案 = 正 diff 之和 / k
    jmp     .Lmo_ret

.Lmo_zero_k:
    xorl    %ecx, %ecx
.Lmo_zloop:
    cmpl    %r14d, %ecx
    jge     .Lmo_zero_ok
    movl    (%r12,%rcx,4), %eax
    cmpl    (%r13,%rcx,4), %eax
    jne     .Lmo_fail_pop
    incl    %ecx
    jmp     .Lmo_zloop
.Lmo_zero_ok:
    xorl    %eax, %eax
    jmp     .Lmo_ret

.Lmo_fail_pop:
    movq    $-1, %rax
.Lmo_ret:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
.Lmo_fail:
    movq    $-1, %rax
    ret
    .size   minOperations, .-minOperations

    .section .note.GNU-stack,"",@progbits
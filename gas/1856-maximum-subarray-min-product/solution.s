# LeetCode 1856. Maximum Subarray Min-Product
# int maxSumMinProduct(int *nums, int numsSize)
# 单调栈 + 前缀和：弹出元素时确定以该元素为最小值的最大区间，
# 区间和由前缀和相减得到，取最大乘积后对 1e9+7 取模。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  maxSumMinProduct
    .type   maxSumMinProduct, @function
maxSumMinProduct:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    leaq    msp_prefix(%rip), %rbx
    leaq    msp_stack(%rip), %r12
    movl    %esi, %r15d             # n

    movq    $0, (%rbx)              # prefix[0] = 0
    xorl    %ecx, %ecx
.Lmp_prefix:
    cmpl    %r15d, %ecx
    jge     .Lmp_prefix_done
    movslq  (%rdi,%rcx,4), %rax
    addq    (%rbx,%rcx,8), %rax
    movq    %rax, 8(%rbx,%rcx,8)
    incl    %ecx
    jmp     .Lmp_prefix

.Lmp_prefix_done:
    xorl    %r13d, %r13d            # best = 0
    xorl    %r8d, %r8d              # 栈内元素个数
    xorl    %r14d, %r14d            # i

.Lmp_scan:
    cmpl    %r15d, %r14d
    jg      .Lmp_finish
    xorl    %r9d, %r9d              # 当前高度，i == n 时为哨兵 0
    cmpl    %r15d, %r14d
    je      .Lmp_have_height
    movl    (%rdi,%r14,4), %r9d

.Lmp_have_height:
.Lmp_pop:
    testl   %r8d, %r8d
    jz      .Lmp_push
    leal    -1(%r8), %eax
    movl    (%r12,%rax,4), %edx     # j = stack.top
    movl    (%rdi,%rdx,4), %ecx     # nums[j]
    cmpl    %r9d, %ecx
    jl      .Lmp_push               # nums[j] 小于当前高度，停止弹出
    decl    %r8d

    xorl    %ecx, %ecx              # left = stack 非空 ? top + 1 : 0
    testl   %r8d, %r8d
    jz      .Lmp_left_ready
    leal    -1(%r8), %esi
    movl    (%r12,%rsi,4), %ecx
    incl    %ecx
.Lmp_left_ready:
    movslq  %r14d, %rsi
    movq    (%rbx,%rsi,8), %rax     # prefix[i]
    movslq  %ecx, %rcx
    subq    (%rbx,%rcx,8), %rax     # 区间和
    movslq  %edx, %rdx
    movslq  (%rdi,%rdx,4), %rcx
    imulq   %rcx, %rax              # nums[j] * 区间和
    cmpq    %r13, %rax
    jle     .Lmp_pop
    movq    %rax, %r13
    jmp     .Lmp_pop

.Lmp_push:
    cmpl    %r15d, %r14d
    jge     .Lmp_next
    movl    %r14d, (%r12,%r8,4)
    incl    %r8d
.Lmp_next:
    incl    %r14d
    jmp     .Lmp_scan

.Lmp_finish:
    movq    %r13, %rax
    xorl    %edx, %edx
    movq    $1000000007, %rcx
    divq    %rcx
    movl    %edx, %eax

    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   maxSumMinProduct, .-maxSumMinProduct

    .bss
    .align  8
msp_prefix:
    .zero   800008
    .align  4
msp_stack:
    .zero   400000

    .section .note.GNU-stack,"",@progbits
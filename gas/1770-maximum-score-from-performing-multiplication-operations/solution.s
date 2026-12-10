# LeetCode 1770. Maximum Score from Performing Multiplication Operations
# int maximumScore(int *nums, int numsSize, int *multipliers, int multipliersSize)
# 区间 DP：执行 i 次操作后，若从左侧取了 j 个数，则从右侧取了 i-j 个数。
# dp[j] 表示该状态的最大得分，按 i 递增、j 递减更新即可使用一维数组。
# 转移：
#   dp[j] = max(dp[j] + m[i-1]*nums[n-1-(i-j)],      # 本次取右端
#               dp[j-1] + m[i-1]*nums[j-1])          # 本次取左端
#
# System V AMD64 ABI: rdi = nums, esi = numsSize,
#                     rdx = multipliers, ecx = multipliersSize

    .text
    .globl  maximumScore
    .type   maximumScore, @function
maximumScore:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %rbx              # nums
    movq    %rdx, %r12              # multipliers
    movl    %esi, %r13d             # n
    movl    %ecx, %r14d             # m
    leaq    mul_dp(%rip), %r15
    movq    $0, (%r15)

    movl    $1, %r10d               # i = 1..m
.Lmx_outer:
    cmpl    %r14d, %r10d
    jg      .Lmx_finish
    movl    %r10d, %eax
    decl    %eax
    movslq  (%r12,%rax,4), %r11     # m[i-1]
    movl    %r10d, %r9d             # j = i..0

.Lmx_inner:
    testl   %r9d, %r9d
    jz      .Lmx_j_zero
    cmpl    %r10d, %r9d
    je      .Lmx_j_full

    # 一般情况
    movl    %r10d, %eax
    subl    %r9d, %eax
    movl    %r13d, %ecx
    subl    %eax, %ecx              # 右端下标 = n - (i - j)
    movq    (%r15,%r9,8), %rax
    movslq  (%rbx,%rcx,4), %rcx
    imulq   %r11, %rcx
    addq    %rcx, %rax

    movq    -8(%r15,%r9,8), %rdx
    movl    %r9d, %r8d
    decl    %r8d
    movslq  (%rbx,%r8,4), %rcx
    imulq   %r11, %rcx
    addq    %rcx, %rdx

    cmpq    %rdx, %rax
    jge     .Lmx_store
    movq    %rdx, %rax
.Lmx_store:
    movq    %rax, (%r15,%r9,8)
    jmp     .Lmx_next_j

.Lmx_j_zero:
    # 全部从右侧取
    movq    (%r15), %rax
    movl    %r13d, %ecx
    subl    %r10d, %ecx
    movslq  (%rbx,%rcx,4), %rcx
    imulq   %r11, %rcx
    addq    %rcx, %rax
    movq    %rax, (%r15)
    jmp     .Lmx_next_j

.Lmx_j_full:
    # 全部从左侧取
    movq    -8(%r15,%r10,8), %rax
    movl    %r10d, %ecx
    decl    %ecx
    movslq  (%rbx,%rcx,4), %rcx
    imulq   %r11, %rcx
    addq    %rcx, %rax
    movq    %rax, (%r15,%r10,8)

.Lmx_next_j:
    decl    %r9d
    jns     .Lmx_inner
    incl    %r10d
    jmp     .Lmx_outer

.Lmx_finish:
    movq    (%r15), %rax
    movl    $1, %ecx
.Lmx_max_loop:
    cmpl    %r14d, %ecx
    jg      .Lmx_ret
    movq    (%r15,%rcx,8), %rdx
    cmpq    %rdx, %rax
    jge     .Lmx_max_next
    movq    %rdx, %rax
.Lmx_max_next:
    incl    %ecx
    jmp     .Lmx_max_loop

.Lmx_ret:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   maximumScore, .-maximumScore

    .bss
    .align  8
mul_dp:
    .zero   8040

    .section .note.GNU-stack,"",@progbits
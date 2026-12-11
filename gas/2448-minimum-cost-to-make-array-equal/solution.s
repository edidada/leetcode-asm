# LeetCode 2448. Minimum Cost to Make Array Equal
# long long minCost(int *nums, int numsSize, int *cost, int costSize)
# 目标值取加权中位数；代价函数是凸函数，
# 用二分查找确定中位数后计算总代价。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = cost,
#                     ecx = costSize, 返回值 rax

    .text
# rdi = nums, esi = n, rdx = cost, ecx = x -> rax = 总代价
.Lmc_cost:
    xorl    %r8d, %r8d              # 总代价（64 位）
    xorl    %r9d, %r9d
.Lmc_loop:
    cmpl    %esi, %r9d
    jge     .Lmc_ret
    movl    (%rdi,%r9,4), %eax
    subl    %ecx, %eax
    movl    %eax, %r10d
    sarl    $31, %r10d
    xorl    %r10d, %eax
    subl    %r10d, %eax             # eax = |nums[i] - x|
    movl    (%rdx,%r9,4), %r11d
    imulq   %r11, %rax
    addq    %rax, %r8
    incl    %r9d
    jmp     .Lmc_loop
.Lmc_ret:
    movq    %r8, %rax
    ret

    .globl  minCost
    .type   minCost, @function
minCost:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp
    movq    %rdi, %rbx              # nums
    movl    %esi, %ebp              # numsSize
    movq    %rdx, %r12              # cost

    # high = max(nums)
    movl    (%rbx), %r14d
    movl    $1, %ecx
.Lmc_max_loop:
    cmpl    %ebp, %ecx
    jge     .Lmc_bs_setup
    movl    (%rbx,%rcx,4), %eax
    cmpl    %r14d, %eax
    jle     .Lmc_max_next
    movl    %eax, %r14d
.Lmc_max_next:
    incl    %ecx
    jmp     .Lmc_max_loop

.Lmc_bs_setup:
    xorl    %r13d, %r13d            # low = 0
.Lmc_bs:
    cmpl    %r14d, %r13d
    jge     .Lmc_answer
    movl    %r13d, %r15d
    addl    %r14d, %r15d
    sarl    $1, %r15d               # mid

    movq    %rbx, %rdi
    movl    %ebp, %esi
    movq    %r12, %rdx
    movl    %r15d, %ecx
    call    .Lmc_cost
    movq    %rax, (%rsp)            # f(mid)

    movq    %rbx, %rdi
    movl    %ebp, %esi
    movq    %r12, %rdx
    leal    1(%r15), %ecx
    call    .Lmc_cost               # f(mid+1)

    cmpq    %rax, (%rsp)
    jle     .Lmc_go_left            # f(mid) <= f(mid+1)，向左收缩
    leal    1(%r15), %r13d
    jmp     .Lmc_bs
.Lmc_go_left:
    movl    %r15d, %r14d
    jmp     .Lmc_bs

.Lmc_answer:
    movq    %rbx, %rdi
    movl    %ebp, %esi
    movq    %r12, %rdx
    movl    %r13d, %ecx
    call    .Lmc_cost
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   minCost, .-minCost

    .section .note.GNU-stack,"",@progbits
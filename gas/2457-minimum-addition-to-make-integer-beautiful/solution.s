# LeetCode 2457. Minimum Addition to Make Integer Beautiful
# long long makeIntegerBeautiful(long long n, int target)
# 逐次把 n 向上取整到 10、100、1000…… 的倍数，检查结果的数位和，
# 找到第一个数位和不超过 target 的候选值，其与 n 的差即为最小增量。
#
# System V AMD64 ABI: rdi = n, esi = target, 返回值 rax

    .text
# rdi = 非负整数 -> eax = 数位和
.Lmb_digit_sum:
    xorl    %r8d, %r8d
    movl    $10, %r9d
.Lmb_ds_loop:
    testq   %rdi, %rdi
    jz      .Lmb_ds_ret
    movq    %rdi, %rax
    xorl    %edx, %edx
    divq    %r9                     # rax = rdi / 10, rdx = 最后一位
    addl    %edx, %r8d
    movq    %rax, %rdi
    jmp     .Lmb_ds_loop
.Lmb_ds_ret:
    movl    %r8d, %eax
    ret

    .globl  makeIntegerBeautiful
    .type   makeIntegerBeautiful, @function
makeIntegerBeautiful:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movq    %rdi, %rbx              # 原始 n
    movl    %esi, %ebp              # target

    # n 本身已经美丽则无需增加
    call    .Lmb_digit_sum
    cmpl    %ebp, %eax
    jle     .Lmb_zero

    movq    $10, %r12               # 当前 10 的幂
    movl    $1, %r13d               # 迭代次数上限保护
.Lmb_loop:
    # rem = n % power
    movq    %rbx, %rax
    xorl    %edx, %edx
    divq    %r12

    # add = (power - rem) % power，即补齐到 power 的倍数所需增量
    movq    %r12, %r14
    subq    %rdx, %r14
    cmpq    %r12, %r14
    jb      .Lmb_add_ok
    xorl    %r14d, %r14d
.Lmb_add_ok:
    # candidate = n + add
    movq    %rbx, %r15
    addq    %r14, %r15

    movq    %r15, %rdi
    call    .Lmb_digit_sum
    cmpl    %ebp, %eax
    jle     .Lmb_found

    imulq   $10, %r12, %r12
    incl    %r13d
    cmpl    $19, %r13d
    jl      .Lmb_loop

.Lmb_found:
    movq    %r14, %rax
    jmp     .Lmb_ret
.Lmb_zero:
    xorl    %eax, %eax

.Lmb_ret:
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   makeIntegerBeautiful, .-makeIntegerBeautiful

    .section .note.GNU-stack,"",@progbits
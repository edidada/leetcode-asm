# LeetCode 3176. Find the Maximum Length of a Good Subsequence I
# int maximumLength(int *nums, int numsSize, int k)
# dp[i][j] 表示以 i 结尾、最多改变 j 次时能得到的最长好子序列。
# 转移来自前面的任意位置 p：若 nums[p] != nums[i] 则消耗一次改变。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, 返回值 eax

    .text
    .globl  maximumLength
    .type   maximumLength, @function
maximumLength:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movl    %esi, %r12d
    movl    %edx, %r13d
    leaq    dp6(%rip), %rbx
    movl    $1, %r15d               # 全局最优
    xorl    %r8d, %r8d              # i
.Lml6_il:
    cmpl    %r12d, %r8d
    jge     .Lml6_id
    movslq  %r8d, %rax
    movl    (%rdi,%rax,4), %r11d    # nums[i]
    xorl    %r9d, %r9d              # j
.Lml6_tl:
    cmpl    %r13d, %r9d
    jg      .Lml6_td
    movl    $1, %r14d               # 以自身为起点
    xorl    %r10d, %r10d            # p
.Lml6_pl:
    cmpl    %r8d, %r10d
    jge     .Lml6_pd
    movslq  %r10d, %rax
    movl    (%rdi,%rax,4), %eax
    xorl    %edx, %edx
    cmpl    %r11d, %eax
    sete    %dl
    xorl    $1, %edx                # 不同则为 1（消耗一次改变）
    cmpl    %edx, %r9d
    jl      .Lml6_pn
    movl    %r10d, %esi
    imull   $26, %esi
    addl    %r9d, %esi
    subl    %edx, %esi
    movslq  %esi, %rsi
    movl    (%rbx,%rsi,4), %eax
    incl    %eax
    cmpl    %r14d, %eax
    jle     .Lml6_pn
    movl    %eax, %r14d
.Lml6_pn:
    incl    %r10d
    jmp     .Lml6_pl
.Lml6_pd:
    movl    %r8d, %esi
    imull   $26, %esi
    addl    %r9d, %esi
    movslq  %esi, %rsi
    movl    %r14d, (%rbx,%rsi,4)
    cmpl    %r15d, %r14d
    jle     .Lml6_tn
    movl    %r14d, %r15d
.Lml6_tn:
    incl    %r9d
    jmp     .Lml6_tl
.Lml6_td:
    incl    %r8d
    jmp     .Lml6_il
.Lml6_id:
    movl    %r15d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   maximumLength, .-maximumLength

    .bss
    .align  4
dp6:
    .zero   52400

    .section .note.GNU-stack,"",@progbits
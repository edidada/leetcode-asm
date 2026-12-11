# LeetCode 2226. Maximum Candies Allocated to K Children
# int maximumCandies(int *candies, int candiesSize, long long k)
# 答案具有单调性：若每个孩子能拿 m 颗，则更小的 m 也一定可以。二分 m，
# 用 sum(candies[i] / m) 判断能否满足 k 个孩子。
#
# System V AMD64 ABI: rdi = candies, esi = candiesSize, rdx = k

    .text
    .globl  maximumCandies
    .type   maximumCandies, @function
maximumCandies:
    pushq   %rbx
    pushq   %rbp
    movq    %rdx, %rbp              # k

    # 单堆最大值
    xorl    %r8d, %r8d
    xorl    %ecx, %ecx
.Lmc_max:
    cmpl    %esi, %ecx
    jge     .Lmc_max_done
    movl    (%rdi,%rcx,4), %eax
    cmpl    %r8d, %eax
    cmovgl  %eax, %r8d
    incl    %ecx
    jmp     .Lmc_max
.Lmc_max_done:

    # 每人 1 颗是否够
    xorl    %r9d, %r9d
    xorl    %ecx, %ecx
.Lmc_cnt_one:
    cmpl    %esi, %ecx
    jge     .Lmc_cnt_one_done
    movslq  (%rdi,%rcx,4), %rax
    addq    %rax, %r9
    incl    %ecx
    jmp     .Lmc_cnt_one
.Lmc_cnt_one_done:
    cmpq    %rbp, %r9
    jb      .Lmc_zero

    movl    $1, %r10d               # lo
    movl    %r8d, %r11d             # hi
    xorl    %ebx, %ebx              # ans = 0

.Lmc_bs:
    cmpl    %r11d, %r10d
    jg      .Lmc_bs_done
    movl    %r10d, %ecx
    addl    %r11d, %ecx
    shrl    $1, %ecx                # mid
    xorl    %r9d, %r9d
    xorl    %r8d, %r8d
.Lmc_count:
    cmpl    %esi, %r8d
    jge     .Lmc_count_done
    movl    (%rdi,%r8,4), %eax
    xorl    %edx, %edx
    divl    %ecx
    addq    %rax, %r9
    incl    %r8d
    jmp     .Lmc_count
.Lmc_count_done:
    cmpq    %rbp, %r9
    jb      .Lmc_lower
    movl    %ecx, %ebx
    leal    1(%rcx), %r10d
    jmp     .Lmc_bs
.Lmc_lower:
    leal    -1(%rcx), %r11d
    jmp     .Lmc_bs

.Lmc_bs_done:
    movl    %ebx, %eax
    popq    %rbp
    popq    %rbx
    ret

.Lmc_zero:
    xorl    %eax, %eax
    popq    %rbp
    popq    %rbx
    ret
    .size   maximumCandies, .-maximumCandies

    .section .note.GNU-stack,"",@progbits
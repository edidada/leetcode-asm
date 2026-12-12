# LeetCode 3153. Sum of Digit Differences of All Pairs
# long long sumDigitDifferences(int *nums, int numsSize)
# 对每个十进制位统计 0..9 的出现次数。
# 该位对答案的贡献是所有不同数字对的数量之和：sum(cnt[a]*cnt[b])，a < b。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 rax

    .text
    .globl  sumDigitDifferences
    .type   sumDigitDifferences, @function
sumDigitDifferences:
    subq    $400, %rsp              # counts[10][10]，共 100 个 dword
    xorl    %eax, %eax
.Lsdd_clr:
    cmpl    $100, %eax
    jge     .Lsdd_count_init
    movl    $0, (%rsp,%rax,4)
    incl    %eax
    jmp     .Lsdd_clr
.Lsdd_count_init:
    xorl    %ecx, %ecx              # i
.Lsdd_num:
    cmpl    %esi, %ecx
    jge     .Lsdd_sum_init
    movl    (%rdi,%rcx,4), %eax
    movl    $10, %r8d               # 剩余位数
.Lsdd_digit:
    testl   %r8d, %r8d
    jz      .Lsdd_num_next
    xorl    %edx, %edx
    movl    $10, %r9d
    divl    %r9d                    # edx = 当前位数字
    movl    $10, %r10d
    subl    %r8d, %r10d             # pos
    imull   $10, %r10d
    addl    %edx, %r10d
    incl    (%rsp,%r10,4)
    decl    %r8d
    jmp     .Lsdd_digit
.Lsdd_num_next:
    incl    %ecx
    jmp     .Lsdd_num
.Lsdd_sum_init:
    xorl    %eax, %eax              # 64 位答案
    xorl    %ecx, %ecx              # pos
.Lsdd_pos:
    cmpl    $10, %ecx
    jge     .Lsdd_done
    xorl    %edx, %edx              # d1
.Lsdd_d1:
    cmpl    $10, %edx
    jge     .Lsdd_pos_next
    leal    1(%rdx), %r8d           # d2
.Lsdd_d2:
    cmpl    $10, %r8d
    jge     .Lsdd_d1_next
    imull   $10, %ecx, %r9d
    addl    %edx, %r9d
    movl    (%rsp,%r9,4), %r10d
    imull   $10, %ecx, %r9d
    addl    %r8d, %r9d
    movl    (%rsp,%r9,4), %r11d
    imulq   %r11, %r10
    addq    %r10, %rax
    incl    %r8d
    jmp     .Lsdd_d2
.Lsdd_d1_next:
    incl    %edx
    jmp     .Lsdd_d1
.Lsdd_pos_next:
    incl    %ecx
    jmp     .Lsdd_pos
.Lsdd_done:
    addq    $400, %rsp
    ret
    .size   sumDigitDifferences, .-sumDigitDifferences

    .section .note.GNU-stack,"",@progbits
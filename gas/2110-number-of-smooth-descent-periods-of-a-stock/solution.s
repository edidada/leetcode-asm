# LeetCode 2110. Number of Smooth Descent Periods of a Stock
# long long getDescentPeriods(int *prices, int pricesSize)
# 一段长度为 L 的连续平滑下降序列贡献 L*(L+1)/2 个周期。
#
# System V AMD64 ABI: rdi = prices, esi = pricesSize

    .text
    .globl  getDescentPeriods
    .type   getDescentPeriods, @function
getDescentPeriods:
    xorl    %eax, %eax              # total
    testl   %esi, %esi
    jle     .Lgd_done
    movl    $1, %edx                # current run length
    movl    $1, %ecx                # i
.Lgd_loop:
    cmpl    %esi, %ecx
    jge     .Lgd_finish
    movl    -4(%rdi,%rcx,4), %r8d
    decl    %r8d                    # prices[i-1] - 1
    cmpl    %r8d, (%rdi,%rcx,4)
    jne     .Lgd_break_run
    incl    %edx
    incl    %ecx
    jmp     .Lgd_loop
.Lgd_break_run:
    movl    %edx, %r8d
    incl    %r8d
    imulq   %rdx, %r8
    shrq    $1, %r8
    addq    %r8, %rax
    movl    $1, %edx
    incl    %ecx
    jmp     .Lgd_loop
.Lgd_finish:
    movl    %edx, %r8d
    incl    %r8d
    imulq   %rdx, %r8
    shrq    $1, %r8
    addq    %r8, %rax
.Lgd_done:
    ret
    .size   getDescentPeriods, .-getDescentPeriods

    .section .note.GNU-stack,"",@progbits
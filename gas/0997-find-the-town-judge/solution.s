# LeetCode 997. Find the Town Judge
# int findJudge(int n, int **trust, int trustSize, int *trustColSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = n, rsi = trust, edx = trustSize, rcx = trustColSize
# 法官的入度减出度恰为 n - 1

    .text
    .globl  findJudge
    .type   findJudge, @function
findJudge:
    leaq    judge_balance(%rip), %r8
    xorl    %eax, %eax
.Lfj_zero:
    cmpl    %edi, %eax
    jg      .Lfj_scan_trust
    movl    $0, (%r8,%rax,4)
    incl    %eax
    jmp     .Lfj_zero
.Lfj_scan_trust:
    xorl    %eax, %eax
.Lfj_loop:
    cmpl    %edx, %eax
    jge     .Lfj_find
    movq    (%rsi,%rax,8), %r9
    movl    (%r9), %r10d            # a 信任 b
    movl    4(%r9), %r11d
    decl    (%r8,%r10,4)            # a 的出度
    incl    (%r8,%r11,4)            # b 的入度
    incl    %eax
    jmp     .Lfj_loop
.Lfj_find:
    leal    -1(%rdi), %r9d
    movl    $1, %eax
.Lfj_find_loop:
    cmpl    %edi, %eax
    jg      .Lfj_none
    cmpl    %r9d, (%r8,%rax,4)
    je      .Lfj_done
    incl    %eax
    jmp     .Lfj_find_loop
.Lfj_done:
    ret
.Lfj_none:
    movl    $-1, %eax
    ret
    .size   findJudge, .-findJudge

    .bss
    .align  4
judge_balance:
    .zero   4004

    .section .note.GNU-stack,"",@progbits
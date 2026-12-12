# LeetCode 861. Score After Flipping Matrix
# int matrixScore(int **grid, int gridSize, int *gridColSize)
#
# 首先通过翻转行保证第一列全为 1；然后每列统计 1 的个数，
# 取 max(ones, rows-ones)，乘以 2^(cols-1-j)。
#
# System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize

    .text
    .globl  matrixScore
    .type   matrixScore, @function
matrixScore:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movq    %rdi, %rbx
    movl    %esi, %r12d             # rows
    movl    (%rdx), %r13d           # cols
    xorl    %r14d, %r14d            # 总和
    xorl    %r15d, %r15d            # 列
.Lmsc_col:
    cmpl    %r13d, %r15d
    jge     .Lmsc_done
    xorl    %ebp, %ebp              # 本列 1 的个数
    xorl    %ecx, %ecx              # 行
.Lmsc_row:
    cmpl    %r12d, %ecx
    jge     .Lmsc_cntdone
    movslq  %ecx, %rax
    movq    (%rbx,%rax,8), %rsi
    movslq  %r15d, %rax
    movl    (%rsi,%rax,4), %eax
    # 若该行第一列为 0，则整行翻转
    movl    (%rsi), %r8d
    testl   %r8d, %r8d
    jnz     .Lmsc_nov
    xorl    $1, %eax
.Lmsc_nov:
    addl    %eax, %ebp
    incl    %ecx
    jmp     .Lmsc_row
.Lmsc_cntdone:
    movl    %r12d, %eax
    subl    %ebp, %eax
    cmpl    %eax, %ebp
    jge     .Lmsc_use
    movl    %eax, %ebp
.Lmsc_use:
    # 位数 = cols-1-j
    movl    %r13d, %ecx
    decl    %ecx
    subl    %r15d, %ecx
    movl    $1, %eax
    shll    %cl, %eax
    imull   %ebp, %eax
    addl    %eax, %r14d
    incl    %r15d
    jmp     .Lmsc_col
.Lmsc_done:
    movl    %r14d, %eax
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   matrixScore, .-matrixScore

    .section .note.GNU-stack,"",@progbits
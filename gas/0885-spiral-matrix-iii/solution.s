# LeetCode 885. Spiral Matrix III
# int **spiralMatrixIII(int rows, int cols, int rStart, int cStart,
#                       int *returnSize, int **returnColumnSizes)
#
# 螺旋走格子：步长按 1,1,2,2,3,3... 递增，每段结束换方向；落在网格内的点按序收集。
#
# System V AMD64 ABI: edi = rows, esi = cols, edx = rStart, ecx = cStart,
#                     r8 = returnSize, r9 = returnColumnSizes

    .text
# addpt：ebp = 计数，r14 = r，r15 = c；越界则忽略
.Lsm_addpt:
    cmpl    $0, %r14d
    jl      .Lsm_ret
    cmpl    %r12d, %r14d
    jge     .Lsm_ret
    cmpl    $0, %r15d
    jl      .Lsm_ret
    cmpl    %r13d, %r15d
    jge     .Lsm_ret
    movl    %ebp, %eax
    shll    $1, %eax
    leaq    pts(%rip), %rcx
    movslq  %eax, %rdx
    movl    %r14d, (%rcx,%rdx,4)
    movl    %r15d, 4(%rcx,%rdx,4)
    leaq    ptrs(%rip), %rcx
    movslq  %ebp, %rdx
    leaq    pts(%rip), %r8
    movl    %ebp, %eax
    shll    $1, %eax
    movslq  %eax, %rax
    leaq    (%r8,%rax,4), %rax
    movq    %rax, (%rcx,%rdx,8)
    incl    %ebp
.Lsm_ret:
    ret

    .globl  spiralMatrixIII
    .type   spiralMatrixIII, @function
spiralMatrixIII:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $24, %rsp

    movl    %edi, %r12d             # rows
    movl    %esi, %r13d             # cols
    movl    %edx, %r14d             # r
    movl    %ecx, %r15d             # c
    movq    %r8, %rbx               # returnSize
    movq    %r9, 8(%rsp)            # returnColumnSizes

    movl    %r12d, %eax
    imull   %r13d, %eax
    movl    %eax, (%rsp)            # 总点数

    xorl    %ebp, %ebp
    call    .Lsm_addpt
    cmpl    (%rsp), %ebp
    jge     .Lsm_done

    xorl    %r9d, %r9d              # 方向 0 东 1 南 2 西 3 北
    movl    $1, %r10d               # 段长
    xorl    %r11d, %r11d            # 已走段数
.Lsm_outer:
    movl    %r10d, 16(%rsp)         # 本段剩余步数
.Lsm_inner:
    cmpl    $0, %r9d
    je      .Lsm_east
    cmpl    $1, %r9d
    je      .Lsm_south
    cmpl    $2, %r9d
    je      .Lsm_west
    decl    %r14d                   # 北
    jmp     .Lsm_move
.Lsm_east:
    incl    %r15d
    jmp     .Lsm_move
.Lsm_south:
    incl    %r14d
    jmp     .Lsm_move
.Lsm_west:
    decl    %r15d
.Lsm_move:
    call    .Lsm_addpt
    cmpl    (%rsp), %ebp
    jge     .Lsm_done
    decl    16(%rsp)
    jnz     .Lsm_inner
    incl    %r9d
    andl    $3, %r9d
    incl    %r11d
    testl   $1, %r11d
    jnz     .Lsm_outer
    incl    %r10d
    jmp     .Lsm_outer
.Lsm_done:
    movl    %ebp, (%rbx)
    leaq    colsz(%rip), %rax
    xorl    %ecx, %ecx
.Lsm_cs:
    cmpl    %ebp, %ecx
    jge     .Lsm_csd
    movl    $2, (%rax,%rcx,4)
    incl    %ecx
    jmp     .Lsm_cs
.Lsm_csd:
    movq    8(%rsp), %rdx
    movq    %rax, (%rdx)
    leaq    ptrs(%rip), %rax
    addq    $24, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   spiralMatrixIII, .-spiralMatrixIII

    .bss
    .align  4
pts:
    .zero   80000
    .align  8
ptrs:
    .zero   80000
    .align  4
colsz:
    .zero   40000

    .section .note.GNU-stack,"",@progbits
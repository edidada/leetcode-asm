# LeetCode 840. Magic Squares In Grid
# int numMagicSquaresInside(int **grid, int gridSize, int *gridColSize)
#
# 枚举 3x3 子方阵：元素为 1..9 且互不相同，8 条线之和都为 15。
#
# System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize

    .text
    .globl  numMagicSquaresInside
    .type   numMagicSquaresInside, @function
numMagicSquaresInside:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movq    %rdi, %rbx
    movl    %esi, %r12d
    movl    (%rdx), %r13d
    xorl    %r14d, %r14d
    xorl    %r15d, %r15d
.Lms_rl:
    leal    -3(%r12), %eax
    cmpl    %eax, %r15d
    jg      .Lms_fin
    xorl    %ebp, %ebp
.Lms_cl:
    leal    -3(%r13), %eax
    cmpl    %eax, %ebp
    jg      .Lms_nextr
    # 拷贝 3x3 到 cells
    xorl    %ecx, %ecx
.Lms_cpi:
    cmpl    $3, %ecx
    jge     .Lms_val
    leal    (%r15,%rcx), %eax
    movslq  %eax, %rax
    movq    (%rbx,%rax,8), %r10
    xorl    %edx, %edx
.Lms_cpj:
    cmpl    $3, %edx
    jge     .Lms_cpin
    leal    (%rbp,%rdx), %eax
    movslq  %eax, %rax
    movl    (%r10,%rax,4), %r9d
    leal    (%rcx,%rcx,2), %r8d
    addl    %edx, %r8d
    movslq  %r8d, %r8
    leaq    cells(%rip), %r11
    movl    %r9d, (%r11,%r8,4)
    incl    %edx
    jmp     .Lms_cpj
.Lms_cpin:
    incl    %ecx
    jmp     .Lms_cpi

.Lms_val:
    leaq    cells(%rip), %r11
    xorl    %ecx, %ecx
    xorl    %r8d, %r8d              # 掩码
.Lms_vl:
    cmpl    $9, %ecx
    jge     .Lms_sums
    movslq  %ecx, %rax
    movl    (%r11,%rax,4), %edx
    cmpl    $1, %edx
    jl      .Lms_nextc
    cmpl    $9, %edx
    jg      .Lms_nextc
    movl    $1, %eax
    pushq   %rcx
    movl    %edx, %ecx
    shll    %cl, %eax
    popq    %rcx
    testl   %r8d, %eax
    jnz     .Lms_nextc
    orl     %eax, %r8d
    incl    %ecx
    jmp     .Lms_vl
.Lms_nextc:
    incl    %ebp
    jmp     .Lms_cl

.Lms_sums:
    # 行
    movl    (%r11), %eax
    addl    4(%r11), %eax
    addl    8(%r11), %eax
    cmpl    $15, %eax
    jne     .Lms_nextc
    movl    12(%r11), %eax
    addl    16(%r11), %eax
    addl    20(%r11), %eax
    cmpl    $15, %eax
    jne     .Lms_nextc
    movl    24(%r11), %eax
    addl    28(%r11), %eax
    addl    32(%r11), %eax
    cmpl    $15, %eax
    jne     .Lms_nextc
    # 列
    movl    (%r11), %eax
    addl    12(%r11), %eax
    addl    24(%r11), %eax
    cmpl    $15, %eax
    jne     .Lms_nextc
    movl    4(%r11), %eax
    addl    16(%r11), %eax
    addl    28(%r11), %eax
    cmpl    $15, %eax
    jne     .Lms_nextc
    movl    8(%r11), %eax
    addl    20(%r11), %eax
    addl    32(%r11), %eax
    cmpl    $15, %eax
    jne     .Lms_nextc
    # 对角线
    movl    (%r11), %eax
    addl    16(%r11), %eax
    addl    32(%r11), %eax
    cmpl    $15, %eax
    jne     .Lms_nextc
    movl    8(%r11), %eax
    addl    16(%r11), %eax
    addl    24(%r11), %eax
    cmpl    $15, %eax
    jne     .Lms_nextc
    incl    %r14d
    jmp     .Lms_nextc
.Lms_nextr:
    incl    %r15d
    jmp     .Lms_rl
.Lms_fin:
    movl    %r14d, %eax
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   numMagicSquaresInside, .-numMagicSquaresInside

    .bss
    .align  4
cells:
    .zero   36

    .section .note.GNU-stack,"",@progbits

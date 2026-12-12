# LeetCode 36. Valid Sudoku
# int isValidSudoku(char **board, int boardSize, int *boardColSize)
#
# 行、列、9 个 3x3 宫各用一个 9 位掩码（每格 1 dword），遍历 81 格：
# 非 '.' 时把 1 << (digit-1) 分别写进行/列/宫掩码，已存在则立即返回 0。
# 掩码放在栈上，每次调用清零。
#
# System V AMD64 ABI: rdi = board, esi = boardSize, rdx = boardColSize

    .text
    .globl isValidSudoku
    .type isValidSudoku, @function
isValidSudoku:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $112, %rsp

    movq    %rdi, %r12              # board
    movq    %rsp, %rdi              # rows / cols / box 共 27 个 dword
    xorl    %eax, %eax
    movl    $27, %ecx
    rep stosd

    xorl    %r13d, %r13d            # r
.Lsd_row:
    cmpl    $9, %r13d
    jge     .Lsd_valid
    xorl    %r14d, %r14d            # c
.Lsd_col:
    cmpl    $9, %r14d
    jge     .Lsd_row_next

    movq    (%r12,%r13,8), %rax
    movslq  %r14d, %rcx
    movzbl  (%rax,%rcx), %edx
    cmpb    $46, %dl                # '.'
    je      .Lsd_next_cell
    subl    $49, %edx               # '0' + 1
    movl    %edx, %ecx
    movl    $1, %r15d
    shll    %cl, %r15d

    leaq    (%rsp,%r13,4), %rax
    testl   %r15d, (%rax)
    jnz     .Lsd_invalid
    orl     %r15d, (%rax)

    leaq    36(%rsp,%r14,4), %rax
    testl   %r15d, (%rax)
    jnz     .Lsd_invalid
    orl     %r15d, (%rax)

    movl    %r13d, %eax             # box = (r/3)*3 + c/3
    xorl    %edx, %edx
    movl    $3, %ecx
    divl    %ecx
    imull   $3, %eax, %eax
    movl    %eax, %ebx
    movl    %r14d, %eax
    xorl    %edx, %edx
    divl    %ecx
    addl    %eax, %ebx

    leaq    72(%rsp,%rbx,4), %rax
    testl   %r15d, (%rax)
    jnz     .Lsd_invalid
    orl     %r15d, (%rax)
.Lsd_next_cell:
    incl    %r14d
    jmp     .Lsd_col
.Lsd_row_next:
    incl    %r13d
    jmp     .Lsd_row
.Lsd_valid:
    movl    $1, %eax
    jmp     .Lsd_ret
.Lsd_invalid:
    xorl    %eax, %eax
.Lsd_ret:
    addq    $112, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size isValidSudoku, .-isValidSudoku

    .section .note.GNU-stack,"",@progbits

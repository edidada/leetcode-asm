# LeetCode 2639. Find the Width of Columns of a Grid
# int *findColumnWidth(int **grid, int gridSize, int *gridColSize, int *returnSize)
# 对每一列求所有数字显示宽度的最大值（负号计入一位）。
#
# System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize,
#                     rcx = returnSize, 返回值 rax 指向静态结果数组

    .text
    .globl  findColumnWidth
    .type   findColumnWidth, @function
findColumnWidth:
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # grid
    movl    %esi, %r13d             # rows
    movq    %rdx, %r14              # gridColSize
    movq    %rcx, %r15              # returnSize

    movl    (%r14), %eax            # 列数
    movl    %eax, (%r15)
    movl    %eax, %r9d              # cols

    xorl    %r8d, %r8d              # 列下标
.Lfcw_col_loop:
    cmpl    %r9d, %r8d
    jge     .Lfcw_done
    xorl    %r10d, %r10d            # 本列最大宽度
    xorl    %r11d, %r11d            # 行下标
.Lfcw_row_loop:
    cmpl    %r13d, %r11d
    jge     .Lfcw_col_next
    movq    (%r12,%r11,8), %rax
    movl    (%rax,%r8,4), %eax
    call    .Ldigit_width
    cmpl    %r10d, %eax
    jle     .Lfcw_row_next
    movl    %eax, %r10d
.Lfcw_row_next:
    incl    %r11d
    jmp     .Lfcw_row_loop

.Lfcw_col_next:
    leaq    fcw_result(%rip), %rax
    movl    %r10d, (%rax,%r8,4)
    incl    %r8d
    jmp     .Lfcw_col_loop

.Lfcw_done:
    leaq    fcw_result(%rip), %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    ret
    .size   findColumnWidth, .-findColumnWidth

# 输入 eax = 整数，输出 eax = 显示宽度；只破坏 eax、ecx、edx
.Ldigit_width:
    xorl    %ecx, %ecx
    testl   %eax, %eax
    jns     .Ldw_positive
    negl    %eax
    incl    %ecx                    # 负号占一位
.Ldw_positive:
    incl    %ecx                    # 至少一位数字
.Ldw_loop:
    cmpl    $10, %eax
    jl      .Ldw_done
    xorl    %edx, %edx
    divl    ten(%rip)
    incl    %ecx
    jmp     .Ldw_loop
.Ldw_done:
    movl    %ecx, %eax
    ret

    .section .rodata
    .align  4
ten:
    .long   10

    .bss
    .align  4
fcw_result:
    .zero   400

    .section .note.GNU-stack,"",@progbits
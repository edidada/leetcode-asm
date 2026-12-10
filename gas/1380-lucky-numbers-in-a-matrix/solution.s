# LeetCode 1380. Lucky Numbers in a Matrix
# int *luckyNumbers(int **matrix, int matrixSize, int *matrixColSize, int *returnSize)
# 先求每行最小值与每列最大值，再收集同时等于行最小值和列最大值的元素。
#
# System V AMD64 ABI: rdi = matrix, esi = matrixSize, rdx = matrixColSize,
#                     rcx = returnSize, 返回值 rax = 结果数组

    .text
    .globl  luckyNumbers
    .type   luckyNumbers, @function
luckyNumbers:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    movq    %rcx, %rbx              # returnSize
    leaq    lucky_row_min(%rip), %r8
    leaq    lucky_col_max(%rip), %r9
    leaq    lucky_result(%rip), %r10
    xorl    %r11d, %r11d            # 结果数量
    testl   %esi, %esi
    jle     .Lln_finish

    movl    (%rdx), %r14d           # 列数

    xorl    %ecx, %ecx
.Lln_init_rows:
    cmpl    %esi, %ecx
    jge     .Lln_init_cols
    movl    $0x7fffffff, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lln_init_rows
.Lln_init_cols:
    xorl    %ecx, %ecx
.Lln_init_cols_loop:
    cmpl    %r14d, %ecx
    jge     .Lln_scan_rows
    movl    $-1, (%r9,%rcx,4)
    incl    %ecx
    jmp     .Lln_init_cols_loop

.Lln_scan_rows:
    xorl    %ecx, %ecx
.Lln_scan_row_loop:
    cmpl    %esi, %ecx
    jge     .Lln_collect
    movq    (%rdi,%rcx,8), %r12
    movl    (%rdx,%rcx,4), %r13d
    xorl    %eax, %eax
.Lln_scan_col_loop:
    cmpl    %r13d, %eax
    jge     .Lln_scan_next_row
    movl    (%r12,%rax,4), %r14d
    cmpl    (%r8,%rcx,4), %r14d
    jge     .Lln_skip_row_min
    movl    %r14d, (%r8,%rcx,4)
.Lln_skip_row_min:
    cmpl    (%r9,%rax,4), %r14d
    jle     .Lln_skip_col_max
    movl    %r14d, (%r9,%rax,4)
.Lln_skip_col_max:
    incl    %eax
    jmp     .Lln_scan_col_loop
.Lln_scan_next_row:
    incl    %ecx
    jmp     .Lln_scan_row_loop

.Lln_collect:
    xorl    %r11d, %r11d
    xorl    %ecx, %ecx
.Lln_col_row:
    cmpl    %esi, %ecx
    jge     .Lln_finish
    movq    (%rdi,%rcx,8), %r12
    movl    (%rdx,%rcx,4), %r13d
    xorl    %eax, %eax
.Lln_col_col:
    cmpl    %r13d, %eax
    jge     .Lln_col_next
    movl    (%r12,%rax,4), %r14d
    cmpl    (%r8,%rcx,4), %r14d
    jne     .Lln_col_skip
    cmpl    (%r9,%rax,4), %r14d
    jne     .Lln_col_skip
    movl    %r14d, (%r10,%r11,4)
    incl    %r11d
.Lln_col_skip:
    incl    %eax
    jmp     .Lln_col_col
.Lln_col_next:
    incl    %ecx
    jmp     .Lln_col_row

.Lln_finish:
    movl    %r11d, (%rbx)
    movq    %r10, %rax
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   luckyNumbers, .-luckyNumbers

    .bss
    .align  4
lucky_row_min:
    .zero   256
lucky_col_max:
    .zero   256
lucky_result:
    .zero   256

    .section .note.GNU-stack,"",@progbits
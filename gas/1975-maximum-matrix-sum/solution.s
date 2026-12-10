# LeetCode 1975. Maximum Matrix Sum
# long long maxMatrixSum(int **matrix, int matrixSize, int *matrixColSize)
# 统计负数个数与最小绝对值：负数个数为偶数时答案取绝对值之和，
# 为奇数时再减去两倍的最小绝对值。
#
# System V AMD64 ABI: rdi = matrix, esi = matrixSize, rdx = matrixColSize

    .text
    .globl  maxMatrixSum
    .type   maxMatrixSum, @function
maxMatrixSum:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14

    movq    %rdi, %r12              # matrix
    movl    %esi, %r13d             # matrixSize
    movq    %rdx, %r14              # matrixColSize
    xorl    %r8d, %r8d              # abs sum (64-bit)
    xorl    %r9d, %r9d              # negative count
    movl    $0x7fffffff, %r10d      # min abs value
    xorl    %ecx, %ecx              # row

.Lms_row_loop:
    cmpl    %r13d, %ecx
    jge     .Lms_finish
    movq    (%r12,%rcx,8), %r11
    movl    (%r14,%rcx,4), %eax     # columns in this row
    xorl    %ebx, %ebx              # column

.Lms_col_loop:
    cmpl    %eax, %ebx
    jge     .Lms_next_row
    movl    (%r11,%rbx,4), %edi
    testl   %edi, %edi
    jns     .Lms_abs_ready
    incl    %r9d
    negl    %edi
.Lms_abs_ready:
    cmpl    %r10d, %edi
    jge     .Lms_add_sum
    movl    %edi, %r10d
.Lms_add_sum:
    movslq  %edi, %rsi
    addq    %rsi, %r8
    incl    %ebx
    jmp     .Lms_col_loop

.Lms_next_row:
    incl    %ecx
    jmp     .Lms_row_loop

.Lms_finish:
    testl   $1, %r9d
    jz      .Lms_done
    movslq  %r10d, %rax
    addq    %rax, %rax
    subq    %rax, %r8
.Lms_done:
    movq    %r8, %rax
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   maxMatrixSum, .-maxMatrixSum

    .section .note.GNU-stack,"",@progbits
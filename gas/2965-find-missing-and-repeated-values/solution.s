# LeetCode 2965. Find Missing and Repeated Values
# int *findMissingAndRepeatedValues(int **grid, int gridSize, int *gridColSize,
#                                  int *returnSize)
# n x n 的网格本应包含 1..n^2 各一次。统计每个数字出现次数，
# 出现 2 次的是重复值，出现 0 次的是缺失值。
# 返回静态数组 [repeated, missing]，returnSize = 2。
#
# System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize,
#                     rcx = returnSize

    .text
    .globl  findMissingAndRepeatedValues
    .type   findMissingAndRepeatedValues, @function
findMissingAndRepeatedValues:
    movq    %rcx, %r11              # returnSize
    movl    %esi, %r9d
    imull   %r9d, %r9d              # total = n * n
    leaq    missing_repeated_counts(%rip), %r8

    # 清空计数数组 1..total
    movl    $1, %eax
.Lfmr_zero:
    cmpl    %r9d, %eax
    jg      .Lfmr_rows
    movl    $0, (%r8,%rax,4)
    incl    %eax
    jmp     .Lfmr_zero

.Lfmr_rows:
    xorl    %r10d, %r10d            # row
.Lfmr_row_loop:
    cmpl    %esi, %r10d
    jge     .Lfmr_scan
    movq    (%rdi,%r10,8), %rax
    xorl    %ecx, %ecx              # col
.Lfmr_col_loop:
    cmpl    %esi, %ecx
    jge     .Lfmr_next_row
    movl    (%rax,%rcx,4), %edx
    incl    (%r8,%rdx,4)
    incl    %ecx
    jmp     .Lfmr_col_loop
.Lfmr_next_row:
    incl    %r10d
    jmp     .Lfmr_row_loop

.Lfmr_scan:
    leaq    missing_repeated_result(%rip), %r9
    xorl    %ecx, %ecx              # repeated
    xorl    %edx, %edx              # missing
    movl    $1, %eax
    movl    %esi, %r10d
    imull   %r10d, %r10d            # total
.Lfmr_scan_loop:
    cmpl    %r10d, %eax
    jg      .Lfmr_done
    cmpl    $2, (%r8,%rax,4)
    jne     .Lfmr_not_repeated
    movl    %eax, %ecx
.Lfmr_not_repeated:
    cmpl    $0, (%r8,%rax,4)
    jne     .Lfmr_scan_next
    movl    %eax, %edx
.Lfmr_scan_next:
    incl    %eax
    jmp     .Lfmr_scan_loop

.Lfmr_done:
    movl    %ecx, (%r9)
    movl    %edx, 4(%r9)
    movl    $2, (%r11)
    movq    %r9, %rax
    ret
    .size   findMissingAndRepeatedValues, .-findMissingAndRepeatedValues

    .bss
    .align  4
missing_repeated_counts:
    .zero   40004
missing_repeated_result:
    .zero   8

    .section .note.GNU-stack,"",@progbits
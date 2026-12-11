# LeetCode 2679. Sum in a Matrix
# int matrixSum(int **nums, int numsSize, int *numsColSize)
# 每行升序排序后，每一列的最大值即为该列所有行中的最大值；求和。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = numsColSize

    .text
    .globl  matrixSum
    .type   matrixSum, @function
matrixSum:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movq    %rdi, %r12              # nums
    movl    %esi, %r13d             # 行数
    movq    %rdx, %r14              # 列数数组
    movl    (%r14), %r15d           # 列数（矩形）

    # 逐行排序
    xorl    %ebx, %ebx
.Lms_sort_row:
    cmpl    %r13d, %ebx
    jge     .Lms_sum_setup
    movq    (%r12,%rbx,8), %rdi
    movl    %r15d, %esi
    call    .Lms_sort
    incl    %ebx
    jmp     .Lms_sort_row

.Lms_sum_setup:
    xorl    %ebp, %ebp              # 总和（64 位）
    xorl    %ecx, %ecx              # 列
.Lms_col:
    cmpl    %r15d, %ecx
    jge     .Lms_done
    movl    $0x80000000, %edx       # 列最大值
    xorl    %eax, %eax              # 行
.Lms_row:
    cmpl    %r13d, %eax
    jge     .Lms_add_col
    movq    (%r12,%rax,8), %rdi
    movl    (%rdi,%rcx,4), %esi
    cmpl    %edx, %esi
    jle     .Lms_next_row
    movl    %esi, %edx
.Lms_next_row:
    incl    %eax
    jmp     .Lms_row
.Lms_add_col:
    movslq  %edx, %rdx
    addq    %rdx, %rbp
    incl    %ecx
    jmp     .Lms_col

.Lms_done:
    movq    %rbp, %rax
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   matrixSum, .-matrixSum

# void ms_sort(int *a, int n) —— 升序堆排序
.Lms_sort:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    subq    $8, %rsp
    movq    %rdi, %rbx
    movl    %esi, %r12d

    movl    %r12d, %ecx
    shrl    $1, %ecx
    decl    %ecx
.Lms_build:
    cmpl    $0, %ecx
    jl      .Lms_build_done
    movl    %ecx, %r14d
    movq    %rbx, %rdi
    movl    %ecx, %esi
    movl    %r12d, %edx
    call    .Lms_sift
    movl    %r14d, %ecx
    decl    %ecx
    jmp     .Lms_build
.Lms_build_done:
    movl    %r12d, %r13d
    decl    %r13d
.Lms_extract:
    cmpl    $0, %r13d
    jle     .Lms_sort_done
    movl    (%rbx), %eax
    movl    (%rbx,%r13,4), %ecx
    movl    %ecx, (%rbx)
    movl    %eax, (%rbx,%r13,4)
    movq    %rbx, %rdi
    xorl    %esi, %esi
    movl    %r13d, %edx
    call    .Lms_sift
    decl    %r13d
    jmp     .Lms_extract
.Lms_sort_done:
    addq    $8, %rsp
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

# void ms_sift(int *a, int start, int end)
.Lms_sift:
    movl    %esi, %eax
    movl    (%rdi,%rax,4), %r8d
.Lms_sift_loop:
    leal    1(%rax,%rax), %ecx
    cmpl    %edx, %ecx
    jge     .Lms_place
    leal    1(%rcx), %r9d
    cmpl    %edx, %r9d
    jge     .Lms_no_right
    movl    (%rdi,%rcx,4), %r10d
    movl    (%rdi,%r9,4), %r11d
    cmpl    %r10d, %r11d
    jle     .Lms_no_right
    movl    %r9d, %ecx
.Lms_no_right:
    movl    (%rdi,%rcx,4), %r9d
    cmpl    %r9d, %r8d
    jge     .Lms_place
    movl    %r9d, (%rdi,%rax,4)
    movl    %ecx, %eax
    jmp     .Lms_sift_loop
.Lms_place:
    movl    %r8d, (%rdi,%rax,4)
    ret

    .section .note.GNU-stack,"",@progbits
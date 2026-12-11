# LeetCode 2248. Intersection of Multiple Arrays
# int *intersectionMulti(int **nums, int numsSize, int *numsColSize, int *returnSize)
# 统计 1..1000 中每个值出现在多少个数组里，出现次数等于数组个数的值
# 即属于所有数组的交集，按升序写入静态结果数组。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = numsColSize,
#                     rcx = returnSize

    .text
    .globl  intersectionMulti
    .type   intersectionMulti, @function
intersectionMulti:
    pushq   %rbx
    pushq   %r12
    pushq   %r13

    movq    %rcx, %r10              # returnSize 指针
    leaq    intersection_counts(%rip), %r8
    leaq    intersection_result(%rip), %r9
    movq    %rdx, %r12              # 每行的列数数组
    xorl    %r11d, %r11d            # 结果个数

    xorl    %ecx, %ecx
.Lim_zero:
    cmpl    $1001, %ecx
    jge     .Lim_rows
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lim_zero

.Lim_rows:
    xorl    %ebx, %ebx              # 行下标
.Lim_row_loop:
    cmpl    %esi, %ebx
    jge     .Lim_scan
    movq    (%rdi,%rbx,8), %rdx
    movl    (%r12,%rbx,4), %ecx
    xorl    %eax, %eax              # 列下标
.Lim_col_loop:
    cmpl    %ecx, %eax
    jge     .Lim_next_row
    movl    (%rdx,%rax,4), %r13d
    incl    (%r8,%r13,4)
    incl    %eax
    jmp     .Lim_col_loop
.Lim_next_row:
    incl    %ebx
    jmp     .Lim_row_loop

.Lim_scan:
    movl    $1, %ecx
.Lim_scan_loop:
    cmpl    $1000, %ecx
    jg      .Lim_done
    cmpl    %esi, (%r8,%rcx,4)
    jne     .Lim_scan_next
    movl    %ecx, (%r9,%r11,4)
    incl    %r11d
.Lim_scan_next:
    incl    %ecx
    jmp     .Lim_scan_loop

.Lim_done:
    movl    %r11d, (%r10)
    movq    %r9, %rax
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   intersectionMulti, .-intersectionMulti

    .bss
    .align  4
intersection_counts:
    .zero   4004
intersection_result:
    .zero   4004

    .section .note.GNU-stack,"",@progbits
# LeetCode 1582. Special Positions in a Binary Matrix
# int numSpecial(int **mat, int matSize, int *matColSize)
# 先统计每行、每列的和，再找出满足 rowSum == 1、colSum == 1 且值为 1 的位置。
#
# System V AMD64 ABI: rdi = mat, esi = matSize, rdx = matColSize

    .text
    .globl  numSpecial
    .type   numSpecial, @function
numSpecial:
    pushq   %rbx
    leaq    special_row_sums(%rip), %r8
    leaq    special_col_sums(%rip), %r9

    # 清零行和、列和数组
    xorl    %ecx, %ecx
    xorl    %eax, %eax
.Lns_zero:
    cmpl    $100, %ecx
    jge     .Lns_rows
    movl    $0, (%r8,%rcx,4)
    movl    $0, (%r9,%rcx,4)
    incl    %ecx
    jmp     .Lns_zero

.Lns_rows:
    xorl    %ecx, %ecx              # row index
.Lns_row_loop:
    cmpl    %esi, %ecx
    jge     .Lns_count_setup
    movq    (%rdi,%rcx,8), %r10
    movl    (%rdx,%rcx,4), %r11d
    xorl    %eax, %eax              # column index
.Lns_col_loop:
    cmpl    %r11d, %eax
    jge     .Lns_row_next
    movl    (%r10,%rax,4), %ebx
    addl    %ebx, (%r8,%rcx,4)
    addl    %ebx, (%r9,%rax,4)
    incl    %eax
    jmp     .Lns_col_loop
.Lns_row_next:
    incl    %ecx
    jmp     .Lns_row_loop

.Lns_count_setup:
    xorl    %eax, %eax              # answer
    xorl    %ecx, %ecx              # row index
.Lns_count_loop:
    cmpl    %esi, %ecx
    jge     .Lns_done
    cmpl    $1, (%r8,%rcx,4)
    jne     .Lns_count_next
    movq    (%rdi,%rcx,8), %r10
    movl    (%rdx,%rcx,4), %r11d
    xorl    %ebx, %ebx              # column index
.Lns_count_inner:
    cmpl    %r11d, %ebx
    jge     .Lns_count_next
    cmpl    $1, (%r9,%rbx,4)
    jne     .Lns_inner_next
    cmpl    $1, (%r10,%rbx,4)
    jne     .Lns_inner_next
    incl    %eax
.Lns_inner_next:
    incl    %ebx
    jmp     .Lns_count_inner
.Lns_count_next:
    incl    %ecx
    jmp     .Lns_count_loop

.Lns_done:
    popq    %rbx
    ret
    .size   numSpecial, .-numSpecial

    .bss
    .align  4
special_row_sums:
    .zero   400
special_col_sums:
    .zero   400

    .section .note.GNU-stack,"",@progbits
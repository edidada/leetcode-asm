# LeetCode 2033. Minimum Operations to Make a Uni-Value Grid
# int minOperationsGrid(int **grid, int gridSize, int *gridColSize, int x)
# 所有元素模 x 的余数必须相同；把每个值除以 x 后取中位数作为目标，
# 答案就是所有数到中位数的距离之和。
#
# System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize, ecx = x

    .text
    .globl  minOperationsGrid
    .type   minOperationsGrid, @function
minOperationsGrid:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %rbx              # grid
    movl    %esi, %r12d             # rows
    movq    %rdx, %r13              # colSize
    movl    %ecx, %r14d             # x
    leaq    uni_grid_values(%rip), %r15
    xorl    %r8d, %r8d              # value count

    # 以第一个元素模 x 的余数作为基准
    movq    (%rbx), %rax
    movl    (%rax), %eax
    xorl    %edx, %edx
    divl    %r14d
    movl    %edx, %r9d              # base remainder

    xorl    %ecx, %ecx              # row
.Lmg_row:
    cmpl    %r12d, %ecx
    jge     .Lmg_sorted
    movq    (%rbx,%rcx,8), %r10
    movl    (%r13,%rcx,4), %r11d
    xorl    %esi, %esi
.Lmg_col:
    cmpl    %r11d, %esi
    jge     .Lmg_next_row
    movl    (%r10,%rsi,4), %eax
    xorl    %edx, %edx
    divl    %r14d
    cmpl    %r9d, %edx
    jne     .Lmg_fail
    movl    %eax, (%r15,%r8,4)
    incl    %r8d
    incl    %esi
    jmp     .Lmg_col
.Lmg_next_row:
    incl    %ecx
    jmp     .Lmg_row

.Lmg_sorted:
    movl    %r8d, %r12d             # value count
    leaq    uni_grid_values(%rip), %rdi
    movl    %r12d, %esi
    call    .Lint_sort

    leaq    uni_grid_values(%rip), %rdi
    movl    %r12d, %ecx
    shrl    $1, %ecx
    movl    (%rdi,%rcx,4), %r13d    # median

    xorl    %r8d, %r8d              # total operations (64-bit)
    xorl    %ecx, %ecx
.Lmg_sum:
    cmpl    %r12d, %ecx
    jge     .Lmg_done
    movl    (%rdi,%rcx,4), %eax
    subl    %r13d, %eax
    movl    %eax, %edx
    sarl    $31, %edx
    xorl    %edx, %eax
    subl    %edx, %eax              # |value - median|
    movslq  %eax, %rax
    addq    %rax, %r8
    incl    %ecx
    jmp     .Lmg_sum
.Lmg_done:
    movl    %r8d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

.Lmg_fail:
    movl    $-1, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   minOperationsGrid, .-minOperationsGrid

# void int_sift(int *a, int start, int end)
.Lint_sift:
    movl    %esi, %eax
    movl    (%rdi,%rax,4), %r8d
.Lis_loop:
    leal    1(%rax,%rax), %ecx
    cmpl    %edx, %ecx
    jge     .Lis_place
    leal    1(%rcx), %r9d
    cmpl    %edx, %r9d
    jge     .Lis_no_right
    movl    (%rdi,%rcx,4), %r10d
    movl    (%rdi,%r9,4), %r11d
    cmpl    %r10d, %r11d
    jle     .Lis_no_right
    movl    %r9d, %ecx
.Lis_no_right:
    movl    (%rdi,%rcx,4), %r10d
    cmpl    %r10d, %r8d
    jge     .Lis_place
    movl    %r10d, (%rdi,%rax,4)
    movl    %ecx, %eax
    jmp     .Lis_loop
.Lis_place:
    movl    %r8d, (%rdi,%rax,4)
    ret

# void int_sort(int *a, int n)
.Lint_sort:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    movq    %rdi, %rbx
    movl    %esi, %r12d
    cmpl    $2, %r12d
    jl      .Lis_done
    movl    %r12d, %r13d
    shrl    $1, %r13d
    decl    %r13d
.Lis_build:
    movq    %rbx, %rdi
    movl    %r13d, %esi
    movl    %r12d, %edx
    call    .Lint_sift
    decl    %r13d
    jns     .Lis_build
    movl    %r12d, %r13d
    decl    %r13d
.Lis_extract:
    movl    (%rbx), %eax
    movl    (%rbx,%r13,4), %ecx
    movl    %ecx, (%rbx)
    movl    %eax, (%rbx,%r13,4)
    movq    %rbx, %rdi
    xorl    %esi, %esi
    movl    %r13d, %edx
    call    .Lint_sift
    decl    %r13d
    jnz     .Lis_extract
.Lis_done:
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

    .bss
    .align  4
uni_grid_values:
    .zero   400000

    .section .note.GNU-stack,"",@progbits
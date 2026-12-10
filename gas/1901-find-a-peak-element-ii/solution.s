# LeetCode 1901. Find a Peak Element II
# int *findPeakGrid(int **mat, int matSize, int *matColSize, int *returnSize)
# 对列二分：取中间列的最大值所在行，比较它左右相邻元素。
# 若左右都不更大则为峰值；若左侧更大则峰值在左半部分，否则在右半部分。
#
# System V AMD64 ABI: rdi = mat, esi = matSize, rdx = matColSize,
#                     rcx = returnSize, 返回值 rax

    .text
    .globl  findPeakGrid
    .type   findPeakGrid, @function
findPeakGrid:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14

    movq    %rcx, %r12              # returnSize
    movl    (%rdx), %r8d            # 列数
    movl    %r8d, %r14d
    decl    %r14d                   # 列数 - 1

    xorl    %r9d, %r9d              # lo
    movl    %r14d, %r10d            # hi
.Lfp_loop:
    cmpl    %r10d, %r9d
    jg      .Lfp_fallback

    leal    (%r9,%r10), %r11d
    shrl    $1, %r11d               # mid

    # 找中间列的最大值所在行
    xorl    %ebx, %ebx
    movq    (%rdi), %rax
    movl    (%rax,%r11,4), %eax
    movl    $1, %edx
.Lfp_row_loop:
    cmpl    %esi, %edx
    jge     .Lfp_row_done
    movq    (%rdi,%rdx,8), %rcx
    cmpl    %eax, (%rcx,%r11,4)
    jle     .Lfp_row_next
    movl    (%rcx,%r11,4), %eax
    movl    %edx, %ebx
.Lfp_row_next:
    incl    %edx
    jmp     .Lfp_row_loop
.Lfp_row_done:
    movq    (%rdi,%rbx,8), %rcx
    movl    (%rcx,%r11,4), %eax     # 中心值

    movl    $-1, %edx               # 左邻居
    testl   %r11d, %r11d
    jz      .Lfp_no_left
    movl    -4(%rcx,%r11,4), %edx
.Lfp_no_left:
    movl    $-1, %r13d              # 右邻居
    cmpl    %r14d, %r11d
    jge     .Lfp_no_right
    movl    4(%rcx,%r11,4), %r13d
.Lfp_no_right:
    cmpl    %edx, %eax
    jl      .Lfp_go_left
    cmpl    %r13d, %eax
    jl      .Lfp_go_right

    leaq    fp_result(%rip), %rdx
    movl    %ebx, (%rdx)
    movl    %r11d, 4(%rdx)
    movq    %rdx, %rax
    movl    $2, (%r12)
    jmp     .Lfp_ret

.Lfp_go_left:
    leal    -1(%r11), %r10d
    jmp     .Lfp_loop
.Lfp_go_right:
    leal    1(%r11), %r9d
    jmp     .Lfp_loop

.Lfp_fallback:
    leaq    fp_result(%rip), %rdx
    movl    $0, (%rdx)
    movl    $0, 4(%rdx)
    movq    %rdx, %rax
    movl    $2, (%r12)

.Lfp_ret:
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   findPeakGrid, .-findPeakGrid

    .bss
    .align  4
fp_result:
    .zero   8

    .section .note.GNU-stack,"",@progbits
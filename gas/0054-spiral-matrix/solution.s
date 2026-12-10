# LeetCode 54. Spiral Matrix
# int *spiralOrder(int **matrix, int m, int n, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = matrix, esi = m, edx = n, rcx = returnSize
# 边界收缩遍历四条边；栈上保存 top/bottom/left/right

    .text
    .globl  spiralOrder
    .type   spiralOrder, @function
spiralOrder:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $24, %rsp
    movq    %rcx, %r12              # returnSize
    movq    %rdi, %r13              # matrix
    movl    %edx, %r14d             # n（列数）
    movl    %esi, %r15d             # m（行数）
    leaq    so_res(%rip), %r8
    xorl    %r9d, %r9d              # 结果计数
    xorl    %ebx, %ebx              # top = 0
    movl    %r15d, %eax
    decl    %eax
    movl    %eax, (%rsp)            # bottom = m - 1
    movl    $0, 4(%rsp)             # left = 0
    movl    %r14d, %eax
    decl    %eax
    movl    %eax, 8(%rsp)           # right = n - 1
.Lso_loop:
    movl    %ebx, %eax
    cmpl    (%rsp), %eax
    jg      .Lso_done
    movl    4(%rsp), %eax
    cmpl    8(%rsp), %eax
    jg      .Lso_done
    movq    (%r13,%rbx,8), %rax     # matrix[top]
    movl    4(%rsp), %ecx           # 从左到右
.Lso_top:
    cmpl    8(%rsp), %ecx
    jg      .Lso_top_done
    movl    (%rax,%rcx,4), %edx
    movl    %edx, (%r8,%r9,4)
    incl    %r9d
    incl    %ecx
    jmp     .Lso_top
.Lso_top_done:
    incl    %ebx                    # top++
    movl    8(%rsp), %ecx           # 右侧列，从上到下
    movl    %ebx, %edx
.Lso_right:
    cmpl    (%rsp), %edx
    jg      .Lso_right_done
    movq    (%r13,%rdx,8), %rax
    movl    (%rax,%rcx,4), %esi
    movl    %esi, (%r8,%r9,4)
    incl    %r9d
    incl    %edx
    jmp     .Lso_right
.Lso_right_done:
    decl    8(%rsp)                 # right--
    movl    %ebx, %eax
    cmpl    (%rsp), %eax
    jg      .Lso_done
    movl    4(%rsp), %eax
    cmpl    8(%rsp), %eax
    jg      .Lso_done
    movl    (%rsp), %edx            # 底行，从右到左
    movq    (%r13,%rdx,8), %rax
    movl    8(%rsp), %ecx
.Lso_bottom:
    cmpl    4(%rsp), %ecx
    jl      .Lso_bottom_done
    movl    (%rax,%rcx,4), %edx
    movl    %edx, (%r8,%r9,4)
    incl    %r9d
    decl    %ecx
    jmp     .Lso_bottom
.Lso_bottom_done:
    decl    (%rsp)                  # bottom--
    movl    %ebx, %eax
    cmpl    (%rsp), %eax
    jg      .Lso_done
    movl    4(%rsp), %eax
    cmpl    8(%rsp), %eax
    jg      .Lso_done
    movl    4(%rsp), %ecx           # 左侧列，从下到上
    movl    (%rsp), %edx
.Lso_left:
    cmpl    %ebx, %edx
    jl      .Lso_left_done
    movq    (%r13,%rdx,8), %rax
    movl    (%rax,%rcx,4), %esi
    movl    %esi, (%r8,%r9,4)
    incl    %r9d
    decl    %edx
    jmp     .Lso_left
.Lso_left_done:
    incl    4(%rsp)                 # left++
    jmp     .Lso_loop
.Lso_done:
    movl    %r9d, (%r12)
    movq    %r8, %rax
    addq    $24, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   spiralOrder, .-spiralOrder

    .bss
    .align  4
so_res:
    .zero   40000

    .section .note.GNU-stack,"",@progbits
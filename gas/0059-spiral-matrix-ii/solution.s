# LeetCode 59. Spiral Matrix II
# int *generateMatrix(int n, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = n, rsi = returnSize，返回展平的 n*n 数组
# 边界收缩按螺旋顺序填 1..n²

    .text
    .globl  generateMatrix
    .type   generateMatrix, @function
generateMatrix:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    subq    $24, %rsp
    movq    %rsi, %r12              # returnSize
    movl    %edi, %r13d             # n
    leaq    gm_res(%rip), %r8
    movl    %r13d, %eax
    imull   %r13d, %eax
    movl    %eax, (%r12)            # *returnSize = n*n
    xorl    %ebx, %ebx              # top = 0
    movl    %r13d, %eax
    decl    %eax
    movl    %eax, (%rsp)            # bottom = n - 1
    movl    $0, 4(%rsp)             # left = 0
    movl    %eax, 8(%rsp)           # right = n - 1
    movl    $1, %r9d                # 待填数字
.Lgm_loop:
    movl    %ebx, %eax
    cmpl    (%rsp), %eax
    jg      .Lgm_done
    movl    4(%rsp), %eax
    cmpl    8(%rsp), %eax
    jg      .Lgm_done
    movl    4(%rsp), %ecx           # 顶行，左→右
.Lgm_top:
    cmpl    8(%rsp), %ecx
    jg      .Lgm_top_done
    movl    %ebx, %eax
    imull   %r13d, %eax
    addl    %ecx, %eax
    movl    %r9d, (%r8,%rax,4)
    incl    %r9d
    incl    %ecx
    jmp     .Lgm_top
.Lgm_top_done:
    incl    %ebx                    # top++
    movl    8(%rsp), %ecx           # 右列，上→下
    movl    %ebx, %edx
.Lgm_right:
    cmpl    (%rsp), %edx
    jg      .Lgm_right_done
    movl    %edx, %eax
    imull   %r13d, %eax
    addl    %ecx, %eax
    movl    %r9d, (%r8,%rax,4)
    incl    %r9d
    incl    %edx
    jmp     .Lgm_right
.Lgm_right_done:
    decl    8(%rsp)                 # right--
    movl    %ebx, %eax
    cmpl    (%rsp), %eax
    jg      .Lgm_done
    movl    4(%rsp), %eax
    cmpl    8(%rsp), %eax
    jg      .Lgm_done
    movl    (%rsp), %edx            # 底行，右→左
    movl    8(%rsp), %ecx
.Lgm_bottom:
    cmpl    4(%rsp), %ecx
    jl      .Lgm_bottom_done
    movl    %edx, %eax
    imull   %r13d, %eax
    addl    %ecx, %eax
    movl    %r9d, (%r8,%rax,4)
    incl    %r9d
    decl    %ecx
    jmp     .Lgm_bottom
.Lgm_bottom_done:
    decl    (%rsp)                  # bottom--
    movl    %ebx, %eax
    cmpl    (%rsp), %eax
    jg      .Lgm_done
    movl    4(%rsp), %eax
    cmpl    8(%rsp), %eax
    jg      .Lgm_done
    movl    4(%rsp), %ecx           # 左列，下→上
    movl    (%rsp), %edx
.Lgm_left:
    cmpl    %ebx, %edx
    jl      .Lgm_left_done
    movl    %edx, %eax
    imull   %r13d, %eax
    addl    %ecx, %eax
    movl    %r9d, (%r8,%rax,4)
    incl    %r9d
    decl    %edx
    jmp     .Lgm_left
.Lgm_left_done:
    incl    4(%rsp)                 # left++
    jmp     .Lgm_loop
.Lgm_done:
    movq    %r8, %rax
    addq    $24, %rsp
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   generateMatrix, .-generateMatrix

    .bss
    .align  4
gm_res:
    .zero   16384

    .section .note.GNU-stack,"",@progbits
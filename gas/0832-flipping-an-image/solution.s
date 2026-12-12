# LeetCode 832. Flipping an Image
# int **flipAndInvertImage(int **image, int imageSize, int *imageColSize,
#                          int *returnSize, int **returnColumnSizes)
# 每行水平翻转（倒序）后取反：out[i][j] = 1 - image[i][n-1-j]。
#
# System V AMD64 ABI: rdi = image, esi = n, rdx = colSize,
#                     rcx = returnSize, r8 = returnColumnSizes

    .text
    .globl  flipAndInvertImage
    .type   flipAndInvertImage, @function
flipAndInvertImage:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # image
    movl    %esi, %r13d             # n
    movq    %rcx, %r14              # returnSize
    movq    %r8, %r15               # returnColumnSizes
    leaq    fi_img(%rip), %rbx
    movl    %r13d, (%r14)

    xorl    %ecx, %ecx              # i
.Lfi_row:
    cmpl    %r13d, %ecx
    jge     .Lfi_done
    movslq  %ecx, %rax
    movq    (%r12,%rax,8), %rsi     # image[i]
    movslq  %ecx, %rdx
    imulq   $20, %rdx, %rdx
    leaq    (%rbx,%rdx,4), %r8      # 输出行
    leaq    fi_rows(%rip), %r9
    movslq  %ecx, %rax
    movq    %r8, (%r9,%rax,8)
    leaq    fi_cols(%rip), %r9
    movl    %r13d, (%r9,%rax,4)

    xorl    %edx, %edx              # j
.Lfi_col:
    cmpl    %r13d, %edx
    jge     .Lfi_nextrow
    movl    %r13d, %eax
    decl    %eax
    subl    %edx, %eax              # n-1-j
    movslq  %eax, %rax
    movl    (%rsi,%rax,4), %r10d
    xorl    $1, %r10d               # 取反
    movslq  %edx, %rax
    movl    %r10d, (%r8,%rax,4)
    incl    %edx
    jmp     .Lfi_col
.Lfi_nextrow:
    incl    %ecx
    jmp     .Lfi_row
.Lfi_done:
    leaq    fi_cols(%rip), %rax
    movq    %rax, (%r15)
    leaq    fi_rows(%rip), %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   flipAndInvertImage, .-flipAndInvertImage

    .bss
    .align  8
fi_img:
    .zero   1600
fi_rows:
    .zero   160
fi_cols:
    .zero   80

    .section .note.GNU-stack,"",@progbits

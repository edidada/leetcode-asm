# LeetCode 48. Rotate Image
# void rotate(int **matrix, int matrixSize, int *matrixColSize)
#
# 顺时针 90 度 = 先沿主对角线转置，再逐行左右反转。
# 原地完成，O(n^2) 时间、O(1) 额外空间。
#
# System V AMD64 ABI: rdi = matrix, esi = n

    .text
    .globl rotate
    .type rotate, @function
rotate:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r13              # matrix
    movl    %esi, %r12d             # n

# ---- 转置：只处理 j > i ----
    xorl    %r14d, %r14d            # i
.Lti:
    cmpl    %r12d, %r14d
    jge     .Lti_done
    movslq  %r14d, %rax
    movq    (%r13,%rax,8), %rbx     # row_i
    movl    %r14d, %r15d
    incl    %r15d                   # j = i + 1
.Ltj:
    cmpl    %r12d, %r15d
    jge     .Ltj_done
    movslq  %r14d, %rax
    movslq  %r15d, %rcx
    movl    (%rbx,%rcx,4), %edx     # row_i[j]
    movq    (%r13,%rcx,8), %r8      # row_j
    movl    (%r8,%rax,4), %r9d      # row_j[i]
    movl    %r9d, (%rbx,%rcx,4)
    movl    %edx, (%r8,%rax,4)
    incl    %r15d
    jmp     .Ltj
.Ltj_done:
    incl    %r14d
    jmp     .Lti
.Lti_done:

# ---- 每行左右反转 ----
    xorl    %r14d, %r14d            # i
.Lri:
    cmpl    %r12d, %r14d
    jge     .Lri_done
    movslq  %r14d, %rax
    movq    (%r13,%rax,8), %rbx
    xorl    %r15d, %r15d            # l
    movl    %r12d, %edx
    decl    %edx                    # r = n - 1
.Lrj:
    cmpl    %edx, %r15d
    jge     .Lrj_done
    movslq  %r15d, %rcx
    movslq  %edx, %rax
    movl    (%rbx,%rcx,4), %r8d
    movl    (%rbx,%rax,4), %r9d
    movl    %r9d, (%rbx,%rcx,4)
    movl    %r8d, (%rbx,%rax,4)
    incl    %r15d
    decl    %edx
    jmp     .Lrj
.Lrj_done:
    incl    %r14d
    jmp     .Lri
.Lri_done:

    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size rotate, .-rotate

    .section .note.GNU-stack,"",@progbits

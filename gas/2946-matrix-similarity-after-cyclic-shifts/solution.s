# LeetCode 2946. Matrix Similarity After Cyclic Shifts
# bool areSimilar(int **mat, int matSize, int *matColSize, int k)
# 每一行都循环右移 k 位，若所有元素保持不变则返回 true。
# 用 (j + k % m) % m 定位移位后应比较的列。
#
# System V AMD64 ABI: rdi = mat, esi = matSize, rdx = matColSize, ecx = k

    .text
    .globl  areSimilar
    .type   areSimilar, @function
areSimilar:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # mat
    movl    %esi, %r13d             # rows
    movl    (%rdx), %r14d           # m = matColSize[0]

    movl    %ecx, %eax
    cltd
    idivl   %r14d
    movl    %edx, %r15d             # shift = k % m

    xorl    %ebx, %ebx              # i = 0
.Las_row:
    cmpl    %r13d, %ebx
    jge     .Las_yes
    movq    (%r12,%rbx,8), %r8      # row i
    xorl    %r9d, %r9d              # j = 0
.Las_col:
    cmpl    %r14d, %r9d
    jge     .Las_next_row
    movl    %r9d, %eax
    addl    %r15d, %eax
    xorl    %edx, %edx
    divl    %r14d                   # edx = (j + shift) % m
    movl    (%r8,%r9,4), %r10d
    cmpl    (%r8,%rdx,4), %r10d
    jne     .Las_no
    incl    %r9d
    jmp     .Las_col
.Las_next_row:
    incl    %ebx
    jmp     .Las_row
.Las_yes:
    movl    $1, %eax
    jmp     .Las_ret
.Las_no:
    xorl    %eax, %eax
.Las_ret:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   areSimilar, .-areSimilar

    .section .note.GNU-stack,"",@progbits
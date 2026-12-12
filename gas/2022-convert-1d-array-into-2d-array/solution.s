# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2022. Convert 1D Array Into 2D Array
    # int **construct2DArray(int *original, int originalSize, int m, int n,
    #                        int *returnSize, int **returnColumnSizes)
    # 若 m*n != originalSize 返回空；否则按行切片，返回行指针数组与列大小数组。
    #
    # System V AMD64 ABI: rdi = original, esi = size, edx = m, ecx = n,
    #                     r8 = returnSize, r9 = returnColumnSizes
    .equ MMAX, 1000
    .bss
    .balign 8
c2_rows:
    .zero 1000 * 8
c2_cols:
    .zero 1000 * 4
    .text
    .globl construct2DArray
construct2DArray:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # original
    movl %esi, %r13d  # size
    movl %edx, %r14d  # m
    movl %ecx, %r15d  # n
    movq %r8, %rbx  # returnSize
    movq %r9, %rbp  # returnColumnSizes
    movl %r14d, %eax
    imull %r15d, %eax
    cmpl %r13d, %eax
    je .Lconstruct2DArrayfill
    movl $0, (%rbx)
    movq $0, (%rbp)
    xorl %eax, %eax
    jmp .Lconstruct2DArrayout
.Lconstruct2DArrayfill:
    leaq c2_cols(%rip), %rdi
    xorl %ecx, %ecx
    movl %r15d, %eax
.Lconstruct2DArraycset:
    cmpl %r14d, %ecx
    jge .Lconstruct2DArraycend
    movl %eax, (%rdi,%rcx,4)
    incl %ecx
    jmp .Lconstruct2DArraycset
.Lconstruct2DArraycend:
    leaq c2_rows(%rip), %r8
    xorl %ecx, %ecx  # i
.Lconstruct2DArrayrows:
    cmpl %r14d, %ecx
    jge .Lconstruct2DArraydone
    movl %ecx, %eax
    imull %r15d, %eax  # i*n
    movslq %eax, %rdx
    leaq (%r12,%rdx,4), %rdx
    movq %rdx, (%r8,%rcx,8)
    incl %ecx
    jmp .Lconstruct2DArrayrows
.Lconstruct2DArraydone:
    movl %r14d, (%rbx)
    leaq c2_cols(%rip), %rax
    movq %rax, (%rbp)
    leaq c2_rows(%rip), %rax
.Lconstruct2DArrayout:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


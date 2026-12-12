# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3963. Create Grid With Exactly One Path
    # char **createGrid(int m, int n, int *returnSize)
    # 构造法：让通路只在最后一列拐一次，其余格子放墙。
    #   m==1 或 n==1：全 '.'
    #   第 0 行：j<n-1 为 '.'，j==n-1 为 '#'
    #   第 1 行：j>=n-2 为 '.'，其余 '#'
    #   其余行：仅 j==n-1 为 '.'
    #
    # System V AMD64 ABI: rdi = m, esi = n, rdx = returnSize
    .equ RMAX, 1024
    .bss
    .balign 8
cg_rows:
    .zero 1024 * 8
    .text
    .globl createGrid
createGrid:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %edi, %r12d  # m
    movl %esi, %r13d  # n
    movq %rdx, %r14  # returnSize
    leaq cg_rows(%rip), %r15
    movl %r12d, (%r14)
    xorl %ebp, %ebp  # i
.LcreateGridloop:
    cmpl %r12d, %ebp
    jge .LcreateGriddone
    movl %r13d, %edi
    incl %edi  # n + 1
    call malloc@PLT
    movslq %ebp, %rdx
    movq %rax, (%r15,%rdx,8)
    movq %rax, %r8
    xorl %ecx, %ecx  # j
.LcreateGridfill:
    cmpl %r13d, %ecx
    jge .LcreateGridfend
    movb $46, %r9b
    cmpl $1, %r12d
    je .LcreateGridstore
    cmpl $1, %r13d
    je .LcreateGridstore
    testl %ebp, %ebp
    jz .LcreateGridrow0
    cmpl $1, %ebp
    je .LcreateGridrow1
    movl %r13d, %edi
    decl %edi
    cmpl %edi, %ecx
    jne .LcreateGridhash
    jmp .LcreateGridstore
.LcreateGridrow0:
    movl %r13d, %edi
    decl %edi
    cmpl %edi, %ecx
    je .LcreateGridhash
    jmp .LcreateGridstore
.LcreateGridrow1:
    movl %r13d, %edi
    subl $2, %edi
    cmpl %edi, %ecx
    jge .LcreateGridstore
.LcreateGridhash:
    movb $35, %r9b
.LcreateGridstore:
    movb %r9b, (%r8,%rcx,1)
    incl %ecx
    jmp .LcreateGridfill
.LcreateGridfend:
    movslq %r13d, %rdx
    movb $0, (%r8,%rdx,1)
    incl %ebp
    jmp .LcreateGridloop
.LcreateGriddone:
    leaq cg_rows(%rip), %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


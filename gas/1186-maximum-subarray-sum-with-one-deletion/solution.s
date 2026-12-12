# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1186. Maximum Subarray Sum with One Deletion
    # int maximumSum(int* arr, int n)
    #
    # a = 还没用过删除机会、以当前位置结尾的最大和（普通 Kadane）；
    # b = 已经删掉过一个元素、以当前位置结尾的最大和。
    # 转移：a' = max(a + x, x)，b' = max(b + x, a)，答案取所有 a、b 的最大值。
    .text
    .globl maximumSum
maximumSum:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movq $-1000000000000000, %r13
    movq $-1000000000000000, %r14
    movq $-1000000000000000, %r15
    xorl %ebp, %ebp
.LmaximumSumloop:
    cmpl %r12d, %ebp
    jge .LmaximumSumdone
    movslq %ebp, %rax
    movslq (%rbx,%rax,4), %rcx
    # 新 b
    movq %r14, %r8
    addq %rcx, %r8
    movq %r13, %r9
    cmpq %r8, %r9
    jle .LmaximumSumb2
    movq %r9, %r8
.LmaximumSumb2:
    # 新 a
    movq %r13, %r10
    addq %rcx, %r10
    cmpq %r10, %rcx
    jle .LmaximumSuma2
    movq %rcx, %r10
.LmaximumSuma2:
    movq %r8, %r14
    movq %r10, %r13
    cmpq %r15, %r13
    jle .LmaximumSumn1
    movq %r13, %r15
.LmaximumSumn1:
    cmpq %r15, %r14
    jle .LmaximumSumn2
    movq %r14, %r15
.LmaximumSumn2:
    incl %ebp
    jmp .LmaximumSumloop
.LmaximumSumdone:
    movl %r15d, %eax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


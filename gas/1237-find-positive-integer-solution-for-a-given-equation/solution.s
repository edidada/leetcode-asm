# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1237. Find Positive Integer Solution for a Given Equation
    # int** findSolution(int (*customfunction)(int, int), int z,
    #                    int* returnSize, int** returnColumnSizes)
    #
    # f 关于 x、y 均单调递增：x 从 1 递增，(x,y) 过大时把 y 减小。
    # 每个 (x,y) 至多被检查一次，O(2000) 次调用。
    .text
    .globl findSolution
findSolution:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    movq %rdi, %r12  # 函数指针
    movl %esi, %r15d  # z
    movq %rdx, 24(%rsp)  # returnSize
    movq %rcx, 32(%rsp)  # returnColumnSizes
    movl $8000, %edi
    call malloc@PLT
    movq %rax, %rbx  # 结果二维数组
    movl $4000, %edi
    call malloc@PLT
    movq %rax, %rbp  # 每行列数数组
    movl $0, 16(%rsp)  # count
    movl $1, %r13d  # x
    movl $1000, %r14d  # y
.LfindSolutionl:
    cmpl $1000, %r13d
    jg .LfindSolutionfin
    testl %r14d, %r14d
    jle .LfindSolutionfin
    movl %r13d, %edi
    movl %r14d, %esi
    call *%r12
    cmpl %r15d, %eax
    je .LfindSolutioneq
    jl .LfindSolutionincx
    decl %r14d
    jmp .LfindSolutionl
.LfindSolutionincx:
    incl %r13d
    jmp .LfindSolutionl
.LfindSolutioneq:
    movl $8, %edi
    call malloc@PLT
    movl %r13d, (%rax)
    movl %r14d, 4(%rax)
    movslq 16(%rsp), %rcx
    movq %rax, (%rbx,%rcx,8)
    movl $2, (%rbp,%rcx,4)
    incl 16(%rsp)
    incl %r13d
    jmp .LfindSolutionl
.LfindSolutionfin:
    movl 16(%rsp), %ecx
    movq 24(%rsp), %rax
    movl %ecx, (%rax)
    movq 32(%rsp), %rax
    movq %rbp, (%rax)
    movq %rbx, %rax
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits


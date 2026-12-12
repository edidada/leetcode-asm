# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 986. Interval List Intersections
    # int** intervalIntersection(int** firstList, int firstListSize, int* firstListColSize,
    #     int** secondList, int secondListSize, int* secondListColSize,
    #     int* returnSize, int** returnColumnSizes)
    #
    # 双指针：两区间交集为 [max(左), min(右)]，右端点较小者前进。
    .text
    .globl intervalIntersection
intervalIntersection:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $56, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movq %rcx, %r13
    movl %r8d, %r14d
    movl %r12d, %r15d
    addl %r14d, %r15d
    testl %r15d, %r15d
    jnz .LintervalIntersectionszok
    movl $1, %r15d
.LintervalIntersectionszok:
    movslq %r15d, %rdi
    shlq $3, %rdi
    call malloc@PLT
    movq %rax, 8(%rsp)
    movslq %r15d, %rdi
    shlq $2, %rdi
    call malloc@PLT
    movq %rax, 16(%rsp)
    movl $0, 24(%rsp)
    movl $0, 28(%rsp)
    movl $0, 32(%rsp)
.LintervalIntersectionloop:
    movl 28(%rsp), %eax
    cmpl %r12d, %eax
    jge .LintervalIntersectiondone
    movl 32(%rsp), %eax
    cmpl %r14d, %eax
    jge .LintervalIntersectiondone
    movslq 28(%rsp), %rax
    movq (%rbx,%rax,8), %rsi
    movslq 32(%rsp), %rdx
    movq (%r13,%rdx,8), %rdi
    movl (%rsi), %r8d
    movl 4(%rsi), %r9d
    movl (%rdi), %r10d
    movl 4(%rdi), %r11d
    movl %r8d, %eax
    cmpl %eax, %r10d
    jle .LintervalIntersectionm1
    movl %r10d, %eax
.LintervalIntersectionm1:
    movl %r9d, %ecx
    cmpl %ecx, %r11d
    jge .LintervalIntersectionm2
    movl %r11d, %ecx
.LintervalIntersectionm2:
    cmpl %ecx, %eax
    jg .LintervalIntersectionadv
    movl %eax, 40(%rsp)
    movl %ecx, 44(%rsp)
    movl $8, %edi
    call malloc@PLT
    movl 40(%rsp), %edx
    movl %edx, (%rax)
    movl 44(%rsp), %edx
    movl %edx, 4(%rax)
    movl 24(%rsp), %ecx
    movslq %ecx, %rcx
    movq 8(%rsp), %rdx
    movq %rax, (%rdx,%rcx,8)
    movq 16(%rsp), %rdx
    movl $2, (%rdx,%rcx,4)
    incl %ecx
    movl %ecx, 24(%rsp)
    movslq 28(%rsp), %rax
    movq (%rbx,%rax,8), %rsi
    movslq 32(%rsp), %rax
    movq (%r13,%rax,8), %rdi
    movl 4(%rsi), %r9d
    movl 4(%rdi), %r11d
.LintervalIntersectionadv:
    cmpl %r11d, %r9d
    jge .LintervalIntersectionadv2
    incl 28(%rsp)
    jmp .LintervalIntersectionloop
.LintervalIntersectionadv2:
    incl 32(%rsp)
    jmp .LintervalIntersectionloop
.LintervalIntersectiondone:
    movq 112(%rsp), %rax
    movl 24(%rsp), %ecx
    movl %ecx, (%rax)
    movq 120(%rsp), %rax
    movq 16(%rsp), %rdx
    movq %rdx, (%rax)
    movq 8(%rsp), %rax
    addq $56, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


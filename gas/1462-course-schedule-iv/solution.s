# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1462. Course Schedule IV
    # bool* checkIfPrerequisite(int numCourses, int** prerequisites, int prerequisitesSize,
    #                           int* prerequisitesColSize, int** queries, int queriesSize,
    #                           int* queriesColSize, int* returnSize)
    #
    # 每门课用 2 个 64 位字表示"可达集合"，做 bitset 版 Floyd 传递闭包。
    .bss
reach62:
    .zero 202 * 8
ans62:
    .zero 100005 * 1
    .text
    .globl checkIfPrerequisite
checkIfPrerequisite:
    pushq %rbp
    movq %rsp, %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $48, %rsp
    movl %edi, (%rsp)  # n
    movq %rsi, 8(%rsp)  # prerequisites
    movl %edx, 16(%rsp)  # prerequisitesSize
    movq %r8, 24(%rsp)  # queries
    movl %r9d, 32(%rsp)  # queriesSize
    movq 24(%rbp), %rax  # returnSize
    movq %rax, 40(%rsp)
    leaq reach62(%rip), %rdi
    xorl %eax, %eax
    movl $202, %ecx
    rep stosq
    leaq reach62(%rip), %r10
    xorl %ecx, %ecx
.LcheckIfPrerequisitepl:
    cmpl 16(%rsp), %ecx
    jge .LcheckIfPrerequisitepld
    movq 8(%rsp), %rsi
    movslq %ecx, %rax
    movq (%rsi,%rax,8), %rsi
    movl (%rsi), %eax  # a
    movl 4(%rsi), %edx  # b
    movslq %eax, %r8
    leaq (%r8,%r8,1), %r8  # 2a
    movl %edx, %r9d
    shrl $6, %r9d
    andl $63, %edx
    movq $1, %r11
    pushq %rcx
    movl %edx, %ecx
    shlq %cl, %r11
    popq %rcx
    movslq %r9d, %r9
    addq %r9, %r8
    orq %r11, (%r10,%r8,8)
    incl %ecx
    jmp .LcheckIfPrerequisitepl
.LcheckIfPrerequisitepld:
    xorl %ecx, %ecx
.LcheckIfPrerequisitekl:
    cmpl (%rsp), %ecx
    jge .LcheckIfPrerequisitekld
    movslq %ecx, %rax
    addq %rax, %rax
    movq (%r10,%rax,8), %r14
    movq 8(%r10,%rax,8), %r15
    movl %ecx, %edx
    shrl $6, %edx  # 字下标
    movq $1, %r11
    pushq %rcx
    andl $63, %ecx
    shlq %cl, %r11
    popq %rcx
    xorl %esi, %esi
.LcheckIfPrerequisiteil:
    cmpl (%rsp), %esi
    jge .LcheckIfPrerequisiteild
    movslq %esi, %rax
    movq %rax, %rdi
    addq %rdi, %rdi
    movslq %edx, %r9
    addq %rdi, %r9  # 2i + word
    movq (%r10,%r9,8), %rax
    testq %r11, %rax
    jz .LcheckIfPrerequisitein
    orq %r14, (%r10,%rdi,8)
    orq %r15, 8(%r10,%rdi,8)
.LcheckIfPrerequisitein:
    incl %esi
    jmp .LcheckIfPrerequisiteil
.LcheckIfPrerequisiteild:
    incl %ecx
    jmp .LcheckIfPrerequisitekl
.LcheckIfPrerequisitekld:
    movq 24(%rsp), %r12
    movl 32(%rsp), %r13d
    leaq ans62(%rip), %rbx
    xorl %ecx, %ecx
.LcheckIfPrerequisiteql:
    cmpl %r13d, %ecx
    jge .LcheckIfPrerequisiteqld
    movslq %ecx, %rax
    movq (%r12,%rax,8), %rdx
    movl (%rdx), %eax
    movl 4(%rdx), %edx
    movslq %eax, %r8
    leaq (%r8,%r8,1), %r8
    movl %edx, %r9d
    shrl $6, %r9d
    andl $63, %edx
    movq $1, %r11
    pushq %rcx
    movl %edx, %ecx
    shlq %cl, %r11
    popq %rcx
    movslq %r9d, %r9
    addq %r9, %r8
    movq (%r10,%r8,8), %rax
    testq %r11, %rax
    setnz %al
    movzbl %al, %eax
    movslq %ecx, %rdx
    movb %al, (%rbx,%rdx,1)
    incl %ecx
    jmp .LcheckIfPrerequisiteql
.LcheckIfPrerequisiteqld:
    movq 40(%rsp), %rax
    movl %r13d, (%rax)
    leaq ans62(%rip), %rax
    addq $48, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits


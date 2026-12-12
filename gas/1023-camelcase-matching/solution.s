# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1023. Camelcase Matching
    # bool* camelMatch(char** queries, int queriesSize, char* pattern, int* returnSize)
    #
    # 双指针：query 里的大写字母必须与 pattern 当前位一一对应，
    # 小写字母可以跳过；最后 pattern 必须恰好匹配完。
    .text
    .globl camelMatch
camelMatch:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movq %rdx, %r13
    movq %rcx, %r14
    xorl %eax, %eax
.LcamelMatchpl:
    cmpb $0, (%r13,%rax,1)
    je .LcamelMatchpld
    incl %eax
    jmp .LcamelMatchpl
.LcamelMatchpld:
    movl %eax, %r15d
    movslq %r12d, %rdi
    call malloc@PLT
    movq %rax, (%rsp)
    movl %r12d, (%r14)
    xorl %r8d, %r8d
.LcamelMatchql:
    cmpl %r12d, %r8d
    jge .LcamelMatchqld
    movslq %r8d, %rax
    movq (%rbx,%rax,8), %rsi
    xorl %r9d, %r9d
    xorl %r10d, %r10d
.LcamelMatchqc:
    movslq %r9d, %rax
    movzbl (%rsi,%rax,1), %edx
    testl %edx, %edx
    jz .LcamelMatchqend
    cmpl $65, %edx
    jb .LcamelMatchlower
    cmpl $90, %edx
    ja .LcamelMatchlower
    movslq %r10d, %rax
    movzbl (%r13,%rax,1), %ecx
    cmpl %edx, %ecx
    jne .LcamelMatchqzero
    incl %r10d
    jmp .LcamelMatchqn
.LcamelMatchlower:
    movslq %r10d, %rax
    movzbl (%r13,%rax,1), %ecx
    cmpl %edx, %ecx
    jne .LcamelMatchqn
    incl %r10d
.LcamelMatchqn:
    incl %r9d
    jmp .LcamelMatchqc
.LcamelMatchqend:
    cmpl %r15d, %r10d
    jne .LcamelMatchqzero
    movl $1, %eax
    jmp .LcamelMatchqst
.LcamelMatchqzero:
    xorl %eax, %eax
.LcamelMatchqst:
    movl %r8d, %ecx
    movslq %ecx, %rcx
    movq (%rsp), %rdx
    movb %al, (%rdx,%rcx,1)
    incl %r8d
    jmp .LcamelMatchql
.LcamelMatchqld:
    movq (%rsp), %rax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


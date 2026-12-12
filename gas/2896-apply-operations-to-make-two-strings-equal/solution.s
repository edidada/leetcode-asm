# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2896. Apply Operations to Make Two Strings Equal
    # int minOperations(char* s1, char* s2, int x)
    #
    .bss
    .balign 4
pos9b:
    .zero 100005 * 4
    .balign 8
dp9b:
    .zero 100005 * 8
    .text
    .globl minOperations
minOperations:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx  # s1
    movq %rsi, %r12  # s2
    movslq %edx, %r13  # x
    xorl %r14d, %r14d
.LminOperationslen:
    cmpb $0, (%rbx,%r14,1)
    je .LminOperationslend
    incl %r14d
    jmp .LminOperationslen
.LminOperationslend:
    xorl %r15d, %r15d  # 不一致个数
    xorl %r8d, %r8d  # 1 的总个数
    xorl %ecx, %ecx
.LminOperationsl:
    cmpq %r14, %rcx
    jge .LminOperationsld
    movb (%rbx,%rcx,1), %al
    movb (%r12,%rcx,1), %dl
    cmpb $49, %al
    jne .LminOperationsn1
    incl %r8d
.LminOperationsn1:
    cmpb $49, %dl
    jne .LminOperationsn2
    incl %r8d
.LminOperationsn2:
    cmpb %dl, %al
    je .LminOperationsn3
    leaq pos9b(%rip), %r9
    movl %ecx, (%r9,%r15,4)
    incl %r15d
.LminOperationsn3:
    incq %rcx
    jmp .LminOperationsl
.LminOperationsld:
    testl $1, %r8d
    jz .LminOperationspar
    movl $-1, %eax
    jmp .LminOperationsret
.LminOperationspar:
    testl %r15d, %r15d
    jnz .LminOperationsgo
    xorl %eax, %eax
    jmp .LminOperationsret
.LminOperationsgo:
    leaq pos9b(%rip), %r8
    leaq dp9b(%rip), %r9
    movq $0, (%r9)
    movq %r13, 8(%r9)
    movl $2, %ecx
.LminOperationsdl:
    cmpl %r15d, %ecx
    jg .LminOperationsdd
    movslq %ecx, %rdx
    movl -4(%r8,%rdx,4), %eax
    subl -8(%r8,%rdx,4), %eax
    addl %eax, %eax
    movslq %eax, %rax
    cmpq %r13, %rax
    jle .LminOperationsm1
    movq %r13, %rax
.LminOperationsm1:
    addq -16(%r9,%rdx,8), %rax
    movq -8(%r9,%rdx,8), %r10
    addq %r13, %r10
    cmpq %r10, %rax
    jle .LminOperationsm2
    movq %r10, %rax
.LminOperationsm2:
    movq %rax, (%r9,%rdx,8)
    incl %ecx
    jmp .LminOperationsdl
.LminOperationsdd:
    movslq %r15d, %rdx
    movl (%r9,%rdx,8), %eax
.LminOperationsret:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 984. String Without AAA or BBB
    # char* strWithout3a3b(int a, int b)
    #
    # 贪心：每次优先放当前剩余较多的字符，若会形成三个连续相同字符则改放另一个。
    .text
    .globl strWithout3a3b
strWithout3a3b:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movl %edi, %ebx
    movl %esi, %ebp
    movl %ebx, %eax
    addl %ebp, %eax
    incl %eax
    movslq %eax, %rdi
    call malloc@PLT
    movq %rax, %r12
    xorl %r13d, %r13d
    xorl %r14d, %r14d
    xorl %r15d, %r15d
.LstrWithout3a3bloop:
    movl %ebx, %eax
    orl %ebp, %eax
    jz .LstrWithout3a3bdone
    movl %ebx, %eax
    cmpl %ebp, %eax
    jl .LstrWithout3a3bbpref
    testl %ebx, %ebx
    jz .LstrWithout3a3bputb
    cmpl $97, %r14d
    jne .LstrWithout3a3bputa
    cmpl $97, %r15d
    jne .LstrWithout3a3bputa
    jmp .LstrWithout3a3bputb
.LstrWithout3a3bbpref:
    testl %ebp, %ebp
    jz .LstrWithout3a3bputa
    cmpl $98, %r14d
    jne .LstrWithout3a3bputb
    cmpl $98, %r15d
    jne .LstrWithout3a3bputb
    jmp .LstrWithout3a3bputa
.LstrWithout3a3bputa:
    movl $97, %r8d
    decl %ebx
    jmp .LstrWithout3a3bst
.LstrWithout3a3bputb:
    movl $98, %r8d
    decl %ebp
.LstrWithout3a3bst:
    movslq %r13d, %rax
    movb %r8b, (%r12,%rax,1)
    incl %r13d
    movl %r14d, %r15d
    movl %r8d, %r14d
    jmp .LstrWithout3a3bloop
.LstrWithout3a3bdone:
    movslq %r13d, %rax
    movb $0, (%r12,%rax,1)
    movq %r12, %rax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


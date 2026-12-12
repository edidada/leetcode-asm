# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3448. Count Substrings Divisible By Last Digit
    # long long countSubstrings(char* s)
    #
    .bss
    .balign 8
h8c:
    .zero 90 * 8
h8t:
    .zero 90 * 8
    .text
    .globl countSubstrings
countSubstrings:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $32, %rsp
    movq %rdi, %r12
    leaq h8c(%rip), %rdi
    movl $90, %ecx
    xorl %eax, %eax
    rep stosq
    leaq h8t(%rip), %rdi
    movl $90, %ecx
    xorl %eax, %eax
    rep stosq
    leaq h8c(%rip), %rbx
    leaq h8t(%rip), %rbp
    xorq %r14, %r14
    xorq %r15, %r15
    xorl %eax, %eax
.LcountSubstringssl:
    cmpb $0, (%r12,%rax,1)
    je .LcountSubstringssd
    incq %rax
    jmp .LcountSubstringssl
.LcountSubstringssd:
    movq %rax, %r13
.LcountSubstringslp:
    cmpq %r13, %r15
    jge .LcountSubstringsld
    movzbl (%r12,%r15,1), %eax
    subl $48, %eax
    movl %eax, (%rsp)
    movl $1, %r8d
.LcountSubstringsdl:
    cmpl $9, %r8d
    jg .LcountSubstringsdd
    leal -1(%r8d), %r9d
    imull $9, %r9d
    xorl %ecx, %ecx
.LcountSubstringsct:
    cmpl $9, %ecx
    jge .LcountSubstringsctd
    leal (%r9d,%ecx,1), %eax
    cdqe 
    movq $0, (%rbp,%rax,8)
    incl %ecx
    jmp .LcountSubstringsct
.LcountSubstringsctd:
    xorl %ecx, %ecx
.LcountSubstringsrl:
    cmpl %r8d, %ecx
    jge .LcountSubstringsrd
    leal (%r9d,%ecx,1), %eax
    cdqe 
    movq (%rbx,%rax,8), %r10
    testq %r10, %r10
    jz .LcountSubstringsrn
    leal (%rcx,%rcx,4), %eax
    addl %eax, %eax
    addl (%rsp), %eax
    xorl %edx, %edx
    divl %r8d
    movl %edx, %eax
    addl %r9d, %eax
    cdqe 
    addq %r10, (%rbp,%rax,8)
.LcountSubstringsrn:
    incl %ecx
    jmp .LcountSubstringsrl
.LcountSubstringsrd:
    movl (%rsp), %eax
    xorl %edx, %edx
    divl %r8d
    addl %r9d, %edx
    movslq %edx, %rdx
    incq (%rbp,%rdx,8)
    movl (%rsp), %eax
    testl %eax, %eax
    jz .LcountSubstringscpq
    cmpl %r8d, %eax
    jne .LcountSubstringscpq
    movslq %r9d, %rdx
    movq (%rbp,%rdx,8), %rax
    addq %rax, %r14
.LcountSubstringscpq:
    xorl %ecx, %ecx
.LcountSubstringscq:
    cmpl $9, %ecx
    jge .LcountSubstringscqd
    leal (%r9d,%ecx,1), %eax
    cdqe 
    movq (%rbp,%rax,8), %rdx
    movq %rdx, (%rbx,%rax,8)
    incl %ecx
    jmp .LcountSubstringscq
.LcountSubstringscqd:
    incl %r8d
    jmp .LcountSubstringsdl
.LcountSubstringsdd:
    incq %r15
    jmp .LcountSubstringslp
.LcountSubstringsld:
    movq %r14, %rax
    addq $32, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


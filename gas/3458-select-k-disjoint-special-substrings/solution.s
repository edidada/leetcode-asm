# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3458. Select K Disjoint Special Substrings
    # bool maxSubstringLength(char* s, int k)
    #
    .text
    .globl maxSubstringLength
maxSubstringLength:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $480, %rsp
    movq %rdi, %r12
    movl %esi, %r13d
    xorl %eax, %eax
.LmaxSubstringLengthsl:
    cmpb $0, (%r12,%rax,1)
    je .LmaxSubstringLengthsd
    incq %rax
    jmp .LmaxSubstringLengthsl
.LmaxSubstringLengthsd:
    movq %rax, %r14
    xorl %ecx, %ecx
.LmaxSubstringLengthini:
    cmpl $26, %ecx
    jge .LmaxSubstringLengthinid
    movl $-1, (%rsp,%rcx,4)
    movl $-1, 104(%rsp,%rcx,4)
    incl %ecx
    jmp .LmaxSubstringLengthini
.LmaxSubstringLengthinid:
    xorq %rcx, %rcx
.LmaxSubstringLengthsc:
    cmpq %r14, %rcx
    jge .LmaxSubstringLengthscd
    movzbl (%r12,%rcx,1), %eax
    subl $97, %eax
    cdqe 
    cmpl $0, (%rsp,%rax,4)
    jge .LmaxSubstringLengthsc2
    movl %ecx, (%rsp,%rax,4)
.LmaxSubstringLengthsc2:
    movl %ecx, 104(%rsp,%rax,4)
    incq %rcx
    jmp .LmaxSubstringLengthsc
.LmaxSubstringLengthscd:
    movl $0, 430(%rsp)
    xorl %r15d, %r15d
.LmaxSubstringLengthc1:
    cmpl $26, %r15d
    jge .LmaxSubstringLengthc1d
    movslq %r15d, %rax
    movl (%rsp,%rax,4), %ecx
    testl %ecx, %ecx
    js .LmaxSubstringLengthc1n
    movl 104(%rsp,%rax,4), %ebp
.LmaxSubstringLengthex:
    movl %ecx, %r8d
    xorl %r9d, %r9d
.LmaxSubstringLengthl1:
    cmpl %ebp, %r8d
    jg .LmaxSubstringLengthl1d
    movzbl (%r12,%r8,1), %eax
    subl $97, %eax
    cdqe 
    movl 104(%rsp,%rax,4), %edx
    cmpl %ebp, %edx
    jle .LmaxSubstringLengthl1n
    movl %edx, %ebp
    movl $1, %r9d
.LmaxSubstringLengthl1n:
    incl %r8d
    jmp .LmaxSubstringLengthl1
.LmaxSubstringLengthl1d:
    testl %r9d, %r9d
    jnz .LmaxSubstringLengthex
    movl %ecx, %r8d
.LmaxSubstringLengthvl:
    cmpl %ebp, %r8d
    jg .LmaxSubstringLengthvd
    movzbl (%r12,%r8,1), %eax
    subl $97, %eax
    cdqe 
    cmpl %ecx, (%rsp,%rax,4)
    jl .LmaxSubstringLengthc1n
    incl %r8d
    jmp .LmaxSubstringLengthvl
.LmaxSubstringLengthvd:
    testl %ecx, %ecx
    jnz .LmaxSubstringLengthok1
    movl %r14d, %eax
    decl %eax
    cmpl %eax, %ebp
    jge .LmaxSubstringLengthc1n
.LmaxSubstringLengthok1:
    movslq 430(%rsp), %rdx
    movl %ecx, 220(%rsp,%rdx,4)
    movl %ebp, 324(%rsp,%rdx,4)
    incl 430(%rsp)
.LmaxSubstringLengthc1n:
    incl %r15d
    jmp .LmaxSubstringLengthc1
.LmaxSubstringLengthc1d:
    movl 430(%rsp), %r9d
    xorl %r8d, %r8d
.LmaxSubstringLengthos:
    cmpl %r9d, %r8d
    jge .LmaxSubstringLengthosd
    movl %r8d, %r10d
    leal 1(%r8d), %ecx
.LmaxSubstringLengthis:
    cmpl %r9d, %ecx
    jge .LmaxSubstringLengthisd
    movslq %ecx, %rdx
    movslq %r10d, %rax
    movl 324(%rsp,%rax,4), %eax
    cmpl %eax, 324(%rsp,%rdx,4)
    jge .LmaxSubstringLengthisn
    movl %ecx, %r10d
.LmaxSubstringLengthisn:
    incl %ecx
    jmp .LmaxSubstringLengthis
.LmaxSubstringLengthisd:
    cmpl %r8d, %r10d
    je .LmaxSubstringLengthosn
    movslq %r8d, %rdx
    movslq %r10d, %rax
    movl 220(%rsp,%rdx,4), %ecx
    movl 324(%rsp,%rdx,4), %esi
    movl 220(%rsp,%rax,4), %edi
    movl 324(%rsp,%rax,4), %ebx
    movl %edi, 220(%rsp,%rdx,4)
    movl %ebx, 324(%rsp,%rdx,4)
    movl %ecx, 220(%rsp,%rax,4)
    movl %esi, 324(%rsp,%rax,4)
.LmaxSubstringLengthosn:
    incl %r8d
    jmp .LmaxSubstringLengthos
.LmaxSubstringLengthosd:
    xorl %r8d, %r8d
    xorl %r10d, %r10d
    movl $-1, %r11d
.LmaxSubstringLengthgl:
    cmpl %r9d, %r8d
    jge .LmaxSubstringLengthgld
    movslq %r8d, %rdx
    movl 220(%rsp,%rdx,4), %eax
    cmpl %r11d, %eax
    jle .LmaxSubstringLengthgn
    incl %r10d
    movl 324(%rsp,%rdx,4), %r11d
.LmaxSubstringLengthgn:
    incl %r8d
    jmp .LmaxSubstringLengthgl
.LmaxSubstringLengthgld:
    xorl %eax, %eax
    cmpl %r13d, %r10d
    jl .LmaxSubstringLengthfin
    movl $1, %eax
.LmaxSubstringLengthfin:
    addq $480, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


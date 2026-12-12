# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1012. Numbers With Repeated Digits
    # int numDupDigitsAtMostN(int n)
    #
    # 用总数减去「各位数字互不相同」的个数。按长度分段统计，再对同长度逐位枚举。
    .bss
    .balign 4
dig:
    .zero 12 * 4
used:
    .zero 12 * 1
    .text
    .globl numDupDigitsAtMostN
numDupDigitsAtMostN:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movl %edi, %ebx
    cmpl $0, %ebx
    jg .LnumDupDigitsAtMostNgo
    xorl %eax, %eax
    jmp .LnumDupDigitsAtMostNout
.LnumDupDigitsAtMostNgo:
    movl %ebx, %eax
    xorl %ecx, %ecx
    movl $10, %r8d
.LnumDupDigitsAtMostNcvt:
    testl %eax, %eax
    jz .LnumDupDigitsAtMostNcvtd
    xorl %edx, %edx
    divl %r8d
    leaq dig(%rip), %rsi
    movslq %ecx, %r9
    movl %edx, (%rsi,%r9,4)
    incl %ecx
    jmp .LnumDupDigitsAtMostNcvt
.LnumDupDigitsAtMostNcvtd:
    movl %ecx, %r12d
    xorl %r9d, %r9d
    movl %r12d, %r10d
    decl %r10d
.LnumDupDigitsAtMostNrev:
    cmpl %r10d, %r9d
    jge .LnumDupDigitsAtMostNrevd
    leaq dig(%rip), %rsi
    movslq %r9d, %r8
    movl (%rsi,%r8,4), %eax
    movslq %r10d, %r8
    movl (%rsi,%r8,4), %edx
    movslq %r9d, %r8
    movl %edx, (%rsi,%r8,4)
    movslq %r10d, %r8
    movl %eax, (%rsi,%r8,4)
    incl %r9d
    decl %r10d
    jmp .LnumDupDigitsAtMostNrev
.LnumDupDigitsAtMostNrevd:
    xorl %r13d, %r13d
    movl $1, %r14d
.LnumDupDigitsAtMostNsl:
    cmpl %r12d, %r14d
    jge .LnumDupDigitsAtMostNsld
    movl $9, %edi
    movl %r14d, %esi
    decl %esi
    call perm
    imull $9, %eax
    addl %eax, %r13d
    incl %r14d
    jmp .LnumDupDigitsAtMostNsl
.LnumDupDigitsAtMostNsld:
    leaq used(%rip), %rdi
    xorl %eax, %eax
    movl $12, %ecx
    rep stosb
    xorl %r15d, %r15d
.LnumDupDigitsAtMostNdl:
    cmpl %r12d, %r15d
    jge .LnumDupDigitsAtMostNdld
    leaq dig(%rip), %rsi
    movslq %r15d, %rax
    movl (%rsi,%rax,4), %ebp
    xorl %r8d, %r8d
    testl %r15d, %r15d
    jnz .LnumDupDigitsAtMostNst
    movl $1, %r8d
.LnumDupDigitsAtMostNst:
.LnumDupDigitsAtMostNdd:
    cmpl %ebp, %r8d
    jge .LnumDupDigitsAtMostNddd
    leaq used(%rip), %rcx
    movslq %r8d, %rax
    cmpb $0, (%rcx,%rax,1)
    jne .LnumDupDigitsAtMostNdn2
    movl $10, %edi
    subl %r15d, %edi
    decl %edi
    movl %r12d, %esi
    subl %r15d, %esi
    decl %esi
    call perm
    addl %eax, %r13d
.LnumDupDigitsAtMostNdn2:
    incl %r8d
    jmp .LnumDupDigitsAtMostNdd
.LnumDupDigitsAtMostNddd:
    leaq used(%rip), %rcx
    movslq %ebp, %rax
    cmpb $0, (%rcx,%rax,1)
    jne .LnumDupDigitsAtMostNdld
    movb $1, (%rcx,%rax,1)
    incl %r15d
    jmp .LnumDupDigitsAtMostNdl
.LnumDupDigitsAtMostNdld:
    cmpl %r12d, %r15d
    jne .LnumDupDigitsAtMostNfin
    incl %r13d
.LnumDupDigitsAtMostNfin:
    movl %ebx, %eax
    subl %r13d, %eax
.LnumDupDigitsAtMostNout:
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    # perm(edi=a, esi=b) -> eax = a*(a-1)*...*(a-b+1)
perm:
    movl $1, %eax
    testl %esi, %esi
    jle .LnumDupDigitsAtMostNd
.LnumDupDigitsAtMostNpl:
    imull %edi, %eax
    decl %edi
    decl %esi
    jnz .LnumDupDigitsAtMostNpl
.LnumDupDigitsAtMostNd:
    ret
    .section .note.GNU-stack,"",@progbits


# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1392. Longest Happy Prefix
    # char* longestPrefix(char* s)
    #
    # KMP 失败函数：pi[n-1] 就是「最长的真前缀同时也是后缀」的长度。
    .bss
    .balign 16
nx92:
    .zero 100005 * 4
ob92:
    .zero 100005 * 1
    .text
    .globl longestPrefix
longestPrefix:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    movq %rdi, %rbx
    xorl %r12d, %r12d
.LlongestPrefixsl:
    cmpb $0, (%rbx,%r12,1)
    je .LlongestPrefixsld
    incl %r12d
    jmp .LlongestPrefixsl
.LlongestPrefixsld:
    leaq nx92(%rip), %rdi
    movl $0, (%rdi)
    cmpl $1, %r12d
    jle .LlongestPrefixkmd
    movl $1, %ecx  # i
    xorl %edx, %edx  # j
.LlongestPrefixkm:
    cmpl %r12d, %ecx
    jge .LlongestPrefixkmd
.LlongestPrefixwl:
    testl %edx, %edx
    jz .LlongestPrefixwx
    movslq %ecx, %rax
    movzbl (%rbx,%rax,1), %eax
    movslq %edx, %r8
    movzbl (%rbx,%r8,1), %r8d
    cmpl %r8d, %eax
    je .LlongestPrefixwx
    movslq %edx, %rax
    decl %eax
    movl (%rdi,%rax,4), %edx
    jmp .LlongestPrefixwl
.LlongestPrefixwx:
    movslq %ecx, %rax
    movzbl (%rbx,%rax,1), %eax
    movslq %edx, %r8
    movzbl (%rbx,%r8,1), %r8d
    cmpl %r8d, %eax
    jne .LlongestPrefixnoi
    incl %edx
.LlongestPrefixnoi:
    movslq %ecx, %rax
    movl %edx, (%rdi,%rax,4)
    incl %ecx
    jmp .LlongestPrefixkm
.LlongestPrefixkmd:
    movl %r12d, %eax
    testl %eax, %eax
    jz .LlongestPrefixzero
    decl %eax
    movslq %eax, %rax
    leaq nx92(%rip), %rdi
    movl (%rdi,%rax,4), %ecx
    jmp .LlongestPrefixcopy
.LlongestPrefixzero:
    xorl %ecx, %ecx
.LlongestPrefixcopy:
    leaq ob92(%rip), %rsi
    xorl %edx, %edx
.LlongestPrefixcp:
    cmpl %ecx, %edx
    jge .LlongestPrefixcpd
    movslq %edx, %rax
    movb (%rbx,%rax,1), %r8b
    movb %r8b, (%rsi,%rax,1)
    incl %edx
    jmp .LlongestPrefixcp
.LlongestPrefixcpd:
    movslq %ecx, %rax
    movb $0, (%rsi,%rax,1)
    movq %rsi, %rax
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1081. Smallest Subsequence of Distinct Characters
    # char* smallestSubsequence(char* s)
    #
    # 单调栈：先统计每个字符的剩余次数，从左到右扫描：
    #   1. 当前字符剩余次数减一；
    #   2. 如果它已经在栈里就跳过；
    #   3. 否则在"栈顶字符更大且后面还会出现"时不断弹栈；
    #   4. 把当前字符入栈。
    .bss
    .balign 4
sd_cnt:
    .zero 32 * 4
sd_used:
    .zero 32 * 4
sd_stk:
    .zero 32 * 4
    .text
    .globl smallestSubsequence
smallestSubsequence:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    leaq sd_cnt(%rip), %rdi
    xorl %eax, %eax
    movl $64, %ecx
    rep stosl
    leaq sd_cnt(%rip), %r8
    movq %rbx, %r9
.LsmallestSubsequencecnt:
    movzbl (%r9), %eax
    testb %al, %al
    jz .LsmallestSubsequencecntd
    subl $97, %eax
    movslq %eax, %rax
    incl (%r8,%rax,4)
    incq %r9
    jmp .LsmallestSubsequencecnt
.LsmallestSubsequencecntd:
    leaq sd_cnt(%rip), %r12
    leaq sd_used(%rip), %r13
    leaq sd_stk(%rip), %r14
    xorl %r15d, %r15d
    movq %rbx, %r9
.LsmallestSubsequencescan:
    movzbl (%r9), %eax
    testb %al, %al
    jz .LsmallestSubsequencescand
    subl $97, %eax
    movslq %eax, %rax
    decl (%r12,%rax,4)
    cmpl $0, (%r13,%rax,4)
    jne .LsmallestSubsequencenext
.LsmallestSubsequencepop:
    testl %r15d, %r15d
    jz .LsmallestSubsequencepush
    movl %r15d, %ecx
    decl %ecx
    movslq %ecx, %rcx
    movl (%r14,%rcx,4), %edx
    cmpl %eax, %edx
    jle .LsmallestSubsequencepush
    movslq %edx, %rdx
    cmpl $0, (%r12,%rdx,4)
    jle .LsmallestSubsequencepush
    movl %r15d, %ecx
    decl %ecx
    movslq %ecx, %rcx
    movl (%r14,%rcx,4), %edx
    movslq %edx, %rdx
    movl $0, (%r13,%rdx,4)
    decl %r15d
    jmp .LsmallestSubsequencepop
.LsmallestSubsequencepush:
    movslq %eax, %rax
    movl %eax, (%r14,%r15,4)
    movl $1, (%r13,%rax,4)
    incl %r15d
.LsmallestSubsequencenext:
    incq %r9
    jmp .LsmallestSubsequencescan
.LsmallestSubsequencescand:
    movslq %r15d, %rdi
    incq %rdi
    call malloc@PLT
    movq %rax, %rbx
    xorl %ecx, %ecx
.LsmallestSubsequenceout:
    cmpl %r15d, %ecx
    jge .LsmallestSubsequenceoutd
    movslq %ecx, %rax
    movl (%r14,%rax,4), %eax
    addl $97, %eax
    movb %al, (%rbx,%rcx,1)
    incl %ecx
    jmp .LsmallestSubsequenceout
.LsmallestSubsequenceoutd:
    movslq %r15d, %rax
    movb $0, (%rbx,%rax,1)
    movq %rbx, %rax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


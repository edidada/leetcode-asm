# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1147. Longest Chunked Palindrome Decomposition
    # int longestDecomposition(char* text)
    #
    # 双指针 + 贪心：从两端各取长度 len 的片段比较，一旦相等就把它算作两段，
    # 指针内收继续；最后中间若还剩内容再算一段。
    .text
    .globl longestDecomposition
longestDecomposition:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    xorl %ecx, %ecx
.LlongestDecompositionsl:
    cmpb $0, (%rbx,%rcx,1)
    je .LlongestDecompositionsd
    incl %ecx
    jmp .LlongestDecompositionsl
.LlongestDecompositionsd:
    movl %ecx, %r12d
    xorl %r13d, %r13d
    movl %r12d, %r14d
    decl %r14d
    xorl %r15d, %r15d
.LlongestDecompositionouter:
    cmpl %r14d, %r13d
    jg .LlongestDecompositionoutd
    movl $1, %ecx
.LlongestDecompositiontry:
    movl %r13d, %eax
    addl %ecx, %eax
    cmpl %r14d, %eax
    jg .LlongestDecompositionfinal
    xorl %r8d, %r8d
.LlongestDecompositioncmp:
    cmpl %ecx, %r8d
    jge .LlongestDecompositionmatch
    movl %r13d, %eax
    addl %r8d, %eax
    cdqe 
    movzbl (%rbx,%rax,1), %edx
    movl %r14d, %eax
    subl %ecx, %eax
    incl %eax
    addl %r8d, %eax
    cdqe 
    movzbl (%rbx,%rax,1), %esi
    cmpb %sil, %dl
    jne .LlongestDecompositionnomatch
    incl %r8d
    jmp .LlongestDecompositioncmp
.LlongestDecompositionmatch:
    addl $2, %r15d
    addl %ecx, %r13d
    subl %ecx, %r14d
    jmp .LlongestDecompositionouter
.LlongestDecompositionnomatch:
    incl %ecx
    jmp .LlongestDecompositiontry
.LlongestDecompositionfinal:
    incl %r15d
    jmp .LlongestDecompositionoutd
.LlongestDecompositionoutd:
    movl %r15d, %eax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3407. Substring Matching Pattern
    # bool hasMatch(char *s, char *p)
    # p 中恰好有一个 '*'，把它拆成前缀 pre 和后缀 suf：
    # 需要 pre 在 s 中某个位置 i 出现，且 suf 在 i + |pre| 之后（含）出现。
    #
    # System V AMD64 ABI: rdi = s, rsi = p
    .text
    .globl hasMatch
hasMatch:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rsi, %r13  # p
    xorl %ecx, %ecx
.LhasMatchfind:
    cmpb $0, (%r13,%rcx)
    je .LhasMatchno_star
    cmpb $42, (%r13,%rcx)
    je .LhasMatchfound
    incl %ecx
    jmp .LhasMatchfind
.LhasMatchfound:
    movl %ecx, %r14d  # |pre|
    leal 1(%rcx), %r8d  # suf 在 p 中的起点
    xorl %r9d, %r9d
.LhasMatchslen:
    leal (%r8,%r9), %eax
    cmpb $0, (%r13,%rax)
    je .LhasMatchslen_done
    incl %r9d
    jmp .LhasMatchslen
.LhasMatchslen_done:
    movl %r9d, %r15d  # |suf|
    xorl %r10d, %r10d
.LhasMatchlen_s:
    cmpb $0, (%rdi,%r10)
    je .LhasMatchlen_s_done
    incl %r10d
    jmp .LhasMatchlen_s
.LhasMatchlen_s_done:
    movl %r10d, %r12d  # n
    movl %r14d, %eax
    addl %r15d, %eax
    cmpl %r12d, %eax
    jg .LhasMatchfalse  # 前后缀无法放不下
    xorl %ebx, %ebx  # i
.LhasMatchouter:
    movl %r12d, %eax
    subl %r14d, %eax
    cmpl %eax, %ebx
    jg .LhasMatchfalse
    xorl %r9d, %r9d
.LhasMatchpre:
    cmpl %r14d, %r9d
    jge .LhasMatchpre_ok
    leal (%rbx,%r9), %eax
    movb (%rdi,%rax), %al
    movb (%r13,%r9), %dl
    cmpb %dl, %al
    jne .LhasMatchnext_i
    incl %r9d
    jmp .LhasMatchpre
.LhasMatchpre_ok:
    leal (%rbx,%r14), %ebp  # j 从 i + |pre| 开始
.LhasMatchsuf_try:
    movl %r12d, %eax
    subl %r15d, %eax
    cmpl %eax, %ebp
    jg .LhasMatchnext_i
    xorl %r9d, %r9d
.LhasMatchsuf_cmp:
    cmpl %r15d, %r9d
    jge .LhasMatchtrue
    leal (%rbp,%r9), %eax
    movb (%rdi,%rax), %al
    leal (%r8,%r9), %ecx
    movb (%r13,%rcx), %dl
    cmpb %dl, %al
    jne .LhasMatchnext_j
    incl %r9d
    jmp .LhasMatchsuf_cmp
.LhasMatchnext_j:
    incl %ebp
    jmp .LhasMatchsuf_try
.LhasMatchnext_i:
    incl %ebx
    jmp .LhasMatchouter
.LhasMatchtrue:
    movl $1, %eax
    jmp .LhasMatchout
.LhasMatchfalse:
    xorl %eax, %eax
    jmp .LhasMatchout
.LhasMatchno_star:
    xorl %ecx, %ecx
.LhasMatcheq:
    movb (%rdi,%rcx), %al
    movb (%r13,%rcx), %dl
    cmpb %dl, %al
    jne .LhasMatchne
    testb %al, %al
    jz .LhasMatchtrue
    incl %ecx
    jmp .LhasMatcheq
.LhasMatchne:
    xorl %eax, %eax
.LhasMatchout:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


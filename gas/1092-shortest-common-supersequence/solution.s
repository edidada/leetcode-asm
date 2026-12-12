# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1092. Shortest Common Supersequence
    # char* shortestCommonSupersequence(char* str1, char* str2)
    #
    # 先求后缀 LCS 表 dp[i][j] = LCS(s1[i:], s2[j:])，从后往前填；
    # 再从头重建：字符相同则同时输出、同时前进；否则比较 dp[i+1][j] 与 dp[i][j+1]，
    # 走 LCS 更大的那边，把落单字符先输出；最后补齐剩余部分。
    .bss
    .balign 4
sc_dp:
    .zero 1006004 * 4
sc_buf:
    .zero 4096 * 1
    .text
    .globl shortestCommonSupersequence
shortestCommonSupersequence:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $9, %rsp
    movq %rdi, %rbx
    movq %rsi, %r12
    xorl %ecx, %ecx
.LshortestCommonSupersequencel1:
    cmpb $0, (%rbx,%rcx,1)
    je .LshortestCommonSupersequencel1d
    incl %ecx
    jmp .LshortestCommonSupersequencel1
.LshortestCommonSupersequencel1d:
    movl %ecx, %r13d
    xorl %ecx, %ecx
.LshortestCommonSupersequencel2:
    cmpb $0, (%r12,%rcx,1)
    je .LshortestCommonSupersequencel2d
    incl %ecx
    jmp .LshortestCommonSupersequencel2
.LshortestCommonSupersequencel2d:
    movl %ecx, %r14d
    movl %r14d, %ebp
    incl %ebp
    leaq sc_dp(%rip), %r15
    movslq %r14d, %rcx
    xorl %eax, %eax
.LshortestCommonSupersequencec0:
    cmpq $0, %rcx
    jl .LshortestCommonSupersequencec0d
    movl %r13d, %eax
    imull %ebp, %eax
    addl %ecx, %eax
    movslq %eax, %rax
    movl $0, (%r15,%rax,4)
    decq %rcx
    jmp .LshortestCommonSupersequencec0
.LshortestCommonSupersequencec0d:
    xorl %ecx, %ecx
.LshortestCommonSupersequencer0:
    cmpl %r13d, %ecx
    jg .LshortestCommonSupersequencer0d
    movl %ecx, %eax
    imull %ebp, %eax
    addl %r14d, %eax
    movslq %eax, %rax
    movl $0, (%r15,%rax,4)
    incl %ecx
    jmp .LshortestCommonSupersequencer0
.LshortestCommonSupersequencer0d:
    movl %r13d, %r8d
    decl %r8d
.LshortestCommonSupersequencei:
    testl %r8d, %r8d
    js .LshortestCommonSupersequenceid
    movl %r14d, %r9d
    decl %r9d
.LshortestCommonSupersequencej:
    testl %r9d, %r9d
    js .LshortestCommonSupersequencejd
    movslq %r8d, %rax
    movzbl (%rbx,%rax,1), %ecx
    movslq %r9d, %rax
    movzbl (%r12,%rax,1), %eax
    cmpl %eax, %ecx
    jne .LshortestCommonSupersequencene
    leal 1(%r8d), %eax
    imull %ebp, %eax
    addl %r9d, %eax
    incl %eax
    movslq %eax, %rax
    movl (%r15,%rax,4), %edx
    incl %edx
    jmp .LshortestCommonSupersequencest
.LshortestCommonSupersequencene:
    leal 1(%r8d), %eax
    imull %ebp, %eax
    addl %r9d, %eax
    movslq %eax, %rax
    movl (%r15,%rax,4), %edx
    movl %r8d, %eax
    imull %ebp, %eax
    addl %r9d, %eax
    incl %eax
    movslq %eax, %rax
    movl (%r15,%rax,4), %eax
    cmpl %edx, %eax
    jle .LshortestCommonSupersequencest
    movl %eax, %edx
.LshortestCommonSupersequencest:
    movl %r8d, %eax
    imull %ebp, %eax
    addl %r9d, %eax
    movslq %eax, %rax
    movl %edx, (%r15,%rax,4)
    decl %r9d
    jmp .LshortestCommonSupersequencej
.LshortestCommonSupersequencejd:
    decl %r8d
    jmp .LshortestCommonSupersequencei
.LshortestCommonSupersequenceid:
    xorl %r8d, %r8d
    xorl %r9d, %r9d
    xorl %r10d, %r10d
    leaq sc_buf(%rip), %r11
.LshortestCommonSupersequencerec:
    cmpl %r13d, %r8d
    jge .LshortestCommonSupersequencetail2
    cmpl %r14d, %r9d
    jge .LshortestCommonSupersequencetail1
    movslq %r8d, %rax
    movzbl (%rbx,%rax,1), %ecx
    movslq %r9d, %rax
    movzbl (%r12,%rax,1), %eax
    cmpl %eax, %ecx
    jne .LshortestCommonSupersequencenq
    movslq %r10d, %rax
    movb %cl, (%r11,%rax,1)
    incl %r10d
    incl %r8d
    incl %r9d
    jmp .LshortestCommonSupersequencerec
.LshortestCommonSupersequencenq:
    leal 1(%r8d), %eax
    imull %ebp, %eax
    addl %r9d, %eax
    movslq %eax, %rax
    movl (%r15,%rax,4), %edx
    movl %r8d, %eax
    imull %ebp, %eax
    addl %r9d, %eax
    incl %eax
    movslq %eax, %rax
    movl (%r15,%rax,4), %eax
    cmpl %eax, %edx
    jl .LshortestCommonSupersequencetake2
    movslq %r8d, %rax
    movzbl (%rbx,%rax,1), %ecx
    movslq %r10d, %rax
    movb %cl, (%r11,%rax,1)
    incl %r10d
    incl %r8d
    jmp .LshortestCommonSupersequencerec
.LshortestCommonSupersequencetake2:
    movslq %r9d, %rax
    movzbl (%r12,%rax,1), %ecx
    movslq %r10d, %rax
    movb %cl, (%r11,%rax,1)
    incl %r10d
    incl %r9d
    jmp .LshortestCommonSupersequencerec
.LshortestCommonSupersequencetail1:
    cmpl %r13d, %r8d
    jge .LshortestCommonSupersequenceemit
    movslq %r8d, %rax
    movzbl (%rbx,%rax,1), %ecx
    movslq %r10d, %rax
    movb %cl, (%r11,%rax,1)
    incl %r10d
    incl %r8d
    jmp .LshortestCommonSupersequencetail1
.LshortestCommonSupersequencetail2:
    cmpl %r14d, %r9d
    jge .LshortestCommonSupersequenceemit
    movslq %r9d, %rax
    movzbl (%r12,%rax,1), %ecx
    movslq %r10d, %rax
    movb %cl, (%r11,%rax,1)
    incl %r10d
    incl %r9d
    jmp .LshortestCommonSupersequencetail2
.LshortestCommonSupersequenceemit:
    movl %r10d, (%rsp)
    movslq %r10d, %rdi
    incq %rdi
    call malloc@PLT
    movl (%rsp), %r10d
    movq %rax, %rbx
    xorl %ecx, %ecx
    leaq sc_buf(%rip), %rsi
.LshortestCommonSupersequencecp:
    cmpl %r10d, %ecx
    jge .LshortestCommonSupersequencecpd
    movslq %ecx, %rax
    movb (%rsi,%rax,1), %dl
    movb %dl, (%rbx,%rax,1)
    incl %ecx
    jmp .LshortestCommonSupersequencecp
.LshortestCommonSupersequencecpd:
    movslq %r10d, %rax
    movb $0, (%rbx,%rax,1)
    movq %rbx, %rax
    addq $9, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


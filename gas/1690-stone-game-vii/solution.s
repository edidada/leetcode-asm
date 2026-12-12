# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1690. Stone Game VII
    # int stoneGameVII(int* stones, int stonesSize)
    #
    # 区间 DP：dp[i][j] = max(剩余和(dp[i+1][j] 情形), 剩余和(dp[i][j-1] 情形))
    # dp[i][j] = max(pre[j+1]-pre[i+1] - dp[i+1][j], pre[j]-pre[i] - dp[i][j-1])
    .bss
pre90:
    .zero 1001 * 4
dp90:
    .zero 1000000 * 4
    .text
    .globl stoneGameVII
stoneGameVII:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    pushq %rbp
    movl %esi, %r13d  # n
    leaq pre90(%rip), %r12
    movl $0, (%r12)
    xorl %ecx, %ecx
.LstoneGameVIIp:
    cmpl %r13d, %ecx
    jge .LstoneGameVIIpd
    movslq %ecx, %rax
    movl (%rdi,%rax,4), %edx
    addl (%r12,%rax,4), %edx
    leaq 1(%rax), %r8
    movl %edx, (%r12,%r8,4)
    incl %ecx
    jmp .LstoneGameVIIp
.LstoneGameVIIpd:
    leaq dp90(%rip), %rbx
    # 对角线清零（跨用例复用同一块静态区，必须复位）
    xorl %ecx, %ecx
.LstoneGameVIIz:
    cmpl %r13d, %ecx
    jge .LstoneGameVIIzd
    movl %ecx, %eax
    imull %r13d, %eax
    addl %ecx, %eax
    movslq %eax, %rax
    movl $0, (%rbx,%rax,4)
    incl %ecx
    jmp .LstoneGameVIIz
.LstoneGameVIIzd:
    movl $2, %r14d  # len
.LstoneGameVIIL:
    cmpl %r13d, %r14d
    jg .LstoneGameVIILd
    xorl %r15d, %r15d  # i
    movl %r13d, %ebp
    subl %r14d, %ebp
.LstoneGameVIII:
    cmpl %ebp, %r15d
    jg .LstoneGameVIIId
    movl %r15d, %r8d
    addl %r14d, %r8d
    decl %r8d  # j
    movl %r15d, %eax
    imull %r13d, %eax  # i*n
    # s1 = pre[j+1] - pre[i+1]
    leal 1(%r8d), %ecx
    movslq %ecx, %rcx
    movl (%r12,%rcx,4), %edx
    leal 1(%r15d), %ecx
    movslq %ecx, %rcx
    subl (%r12,%rcx,4), %edx
    # a = s1 - dp[i+1][j]
    leal 1(%r15d), %ecx
    imull %r13d, %ecx
    addl %r8d, %ecx
    movslq %ecx, %rcx
    subl (%rbx,%rcx,4), %edx
    # s2 = pre[j] - pre[i]
    movslq %r8d, %r9
    movl (%r12,%r9,4), %r10d
    movslq %r15d, %r9
    subl (%r12,%r9,4), %r10d
    # b = s2 - dp[i][j-1]
    movl %eax, %ecx
    addl %r8d, %ecx
    decl %ecx
    movslq %ecx, %rcx
    subl (%rbx,%rcx,4), %r10d
    cmpl %r10d, %edx
    jge .LstoneGameVIIst
    movl %r10d, %edx
.LstoneGameVIIst:
    movl %eax, %ecx
    addl %r8d, %ecx
    movslq %ecx, %rcx
    movl %edx, (%rbx,%rcx,4)
    incl %r15d
    jmp .LstoneGameVIII
.LstoneGameVIIId:
    incl %r14d
    jmp .LstoneGameVIIL
.LstoneGameVIILd:
    movl %r13d, %eax
    decl %eax
    movslq %eax, %rax
    movl (%rbx,%rax,4), %eax
    popq %rbp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


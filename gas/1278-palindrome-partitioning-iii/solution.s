# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1278. Palindrome Partitioning III
    # int palindromePartition(char* s, int k)
    #
    # cost[i][j] = 把 s[i..j] 变成回文的最少改动数；
    # dp[m][i] = 把前 i 个字符切成 m 段回文的最小总改动。
    .bss
    .balign 16
cost78:
    .zero 10201 * 4
dp78:
    .zero 10201 * 4
    .text
    .globl palindromePartition
palindromePartition:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d  # k
    xorl %r13d, %r13d
.LpalindromePartitionlen:
    cmpb $0, (%rbx,%r13,1)
    je .LpalindromePartitiongo
    incl %r13d
    jmp .LpalindromePartitionlen
.LpalindromePartitiongo:
    leaq cost78(%rip), %r14
    # 长度 1
    xorl %ecx, %ecx
.LpalindromePartitionc1:
    cmpl %r13d, %ecx
    jge .LpalindromePartitionc2
    movl %ecx, %eax
    imull %r13d, %eax
    addl %ecx, %eax
    movslq %eax, %rax
    movl $0, (%r14,%rax,4)
    incl %ecx
    jmp .LpalindromePartitionc1
.LpalindromePartitionc2:
    movl $2, %r8d
.LpalindromePartitioncl:
    cmpl %r13d, %r8d
    jg .LpalindromePartitiondp
    xorl %ecx, %ecx
.LpalindromePartitionci:
    movl %ecx, %eax
    addl %r8d, %eax
    decl %eax  # j = i + len - 1
    cmpl %r13d, %eax
    jge .LpalindromePartitioncn
    movl %eax, %r9d  # j
    movzbl (%rbx,%rcx,1), %eax
    movzbl (%rbx,%r9,1), %edx
    xorl %r15d, %r15d
    cmpl %edx, %eax
    je .LpalindromePartitionsame
    movl $1, %r15d
.LpalindromePartitionsame:
    # cost[i][j] = cost[i+1][j-1] + (s[i]!=s[j])
    cmpl $2, %r8d  # 长度 2 时内层为空串
    je .LpalindromePartitionst
    movl %ecx, %eax
    incl %eax
    imull %r13d, %eax
    addl %r9d, %eax
    decl %eax
    movslq %eax, %rax
    addl (%r14,%rax,4), %r15d
.LpalindromePartitionst:
    movl %ecx, %eax
    imull %r13d, %eax
    addl %r9d, %eax
    movslq %eax, %rax
    movl %r15d, (%r14,%rax,4)
    incl %ecx
    jmp .LpalindromePartitionci
.LpalindromePartitioncn:
    incl %r8d
    jmp .LpalindromePartitioncl
.LpalindromePartitiondp:
    leaq dp78(%rip), %r15
    # dp[1][i] = cost[0][i-1]
    movl $1, %ecx
.LpalindromePartitionb1:
    cmpl %r13d, %ecx
    jg .LpalindromePartitionm2
    movl %r13d, %eax
    addl %ecx, %eax  # 1*N + i
    movslq %eax, %rax
    movl %ecx, %edx
    decl %edx
    movslq %edx, %rdx
    movl (%r14,%rdx,4), %r8d  # cost[0][i-1]
    movl %r8d, (%r15,%rax,4)
    incl %ecx
    jmp .LpalindromePartitionb1
.LpalindromePartitionm2:
    movl $2, %r8d  # m
.LpalindromePartitionml:
    cmpl %r12d, %r8d
    jg .LpalindromePartitionfin
    movl %r8d, %r9d  # i 从 m 开始
.LpalindromePartitionmi:
    cmpl %r13d, %r9d
    jg .LpalindromePartitionmn
    movl $2147483632, %r10d  # best
    movl %r8d, %ecx
    decl %ecx  # j 从 m-1
.LpalindromePartitionmj:
    cmpl %r9d, %ecx
    jge .LpalindromePartitionmje
    # dp[m-1][j]
    movl %r8d, %eax
    decl %eax
    imull %r13d, %eax
    addl %ecx, %eax
    movslq %eax, %rax
    movl (%r15,%rax,4), %edx
    # cost[j][i-1]
    movl %ecx, %eax
    imull %r13d, %eax
    addl %r9d, %eax
    decl %eax
    movslq %eax, %rax
    addl (%r14,%rax,4), %edx
    cmpl %r10d, %edx
    jge .LpalindromePartitionmjn
    movl %edx, %r10d
.LpalindromePartitionmjn:
    incl %ecx
    jmp .LpalindromePartitionmj
.LpalindromePartitionmje:
    movl %r8d, %eax
    imull %r13d, %eax
    addl %r9d, %eax
    movslq %eax, %rax
    movl %r10d, (%r15,%rax,4)
    incl %r9d
    jmp .LpalindromePartitionmi
.LpalindromePartitionmn:
    incl %r8d
    jmp .LpalindromePartitionml
.LpalindromePartitionfin:
    movl %r12d, %eax
    imull %r13d, %eax
    addl %r13d, %eax
    movslq %eax, %rax
    movl (%r15,%rax,4), %eax
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


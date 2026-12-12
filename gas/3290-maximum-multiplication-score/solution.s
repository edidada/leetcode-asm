# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3290. Maximum Multiplication Score
    # long long maxScore(int *a, int aSize, int *b, int bSize)
    # dp[t] 表示从 b 中已选出 t 个下标时的最大得分，倒序更新 t = 4..1。
    #
    # System V AMD64 ABI: rdi = a, esi = aSize, rdx = b, ecx = bSize, 返回值 rax
    .text
    .globl maxScore
maxScore:
    pushq %rbp
    movq %rsp, %rbp
    subq $48, %rsp
    movq $0, -40(%rbp)
    movq $13835058055282163712, %rax
    movq %rax, -32(%rbp)
    movq %rax, -24(%rbp)
    movq %rax, -16(%rbp)
    movq %rax, -8(%rbp)
    movl %ecx, %r11d  # bSize
    xorl %r9d, %r9d
.LmaxScoreouter:
    cmpl %r11d, %r9d
    jge .LmaxScoredone
    movslq (%rdx,%r9,4), %r8  # b[i]
    movl $4, %r10d
.LmaxScoreinner:
    testl %r10d, %r10d
    jz .LmaxScorenext_i
    movq -48(%rbp,%r10,8), %rax  # dp[t-1]
    movq $13835058055282163712, %rcx
    cmpq %rcx, %rax
    je .LmaxScoreskip
    movslq -4(%rdi,%r10,4), %rcx  # a[t-1]
    imulq %r8, %rcx
    addq %rcx, %rax
    movq -40(%rbp,%r10,8), %rcx  # dp[t]
    cmpq %rcx, %rax
    jle .LmaxScoreskip
    movq %rax, -40(%rbp,%r10,8)
.LmaxScoreskip:
    decl %r10d
    jmp .LmaxScoreinner
.LmaxScorenext_i:
    incl %r9d
    jmp .LmaxScoreouter
.LmaxScoredone:
    movq -8(%rbp), %rax
    movq %rbp, %rsp
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits


# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3332. Maximum Points Tourist Can Earn
    # int maxScore(int n, int k, int **stayScore, int stayScoreSize,
    #              int *stayScoreColSize, int **travelScore, int travelScoreSize,
    #              int *travelScoreColSize)
    # dp[city] 表示当前天结束时的最大得分：
    #   newdp[j] = max(dp[j] + stayScore[i][j], max_{h != j}(dp[h] + travelScore[h][j]))
    # 初始时（第 0 天之前）所有城市得分都是 0。
    #
    # System V AMD64 ABI: rdi = n, esi = k, rdx = stayScore, ecx = stayScoreSize,
    #                     r8 = stayScoreColSize, r9 = travelScore
    .bss
    .balign 4
t3332_cur:
    .zero 205 * 4
t3332_next:
    .zero 205 * 4
    .text
    .globl maxScore
maxScore:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movl %edi, %r12d  # n
    movl %esi, %r13d  # k
    movq %rdx, %r14  # stayScore
    movq %r9, %r15  # travelScore
    leaq t3332_cur(%rip), %rdi
    xorl %eax, %eax
    movl %r12d, %ecx
    rep stosl
    movl $1, %ebp  # 第几天
.LmaxScoreday:
    cmpl %r13d, %ebp
    jg .LmaxScoreanswer
    leal -1(%rbp), %eax
    movq (%r14,%rax,8), %rbx  # stayScore[i-1]
    xorl %r10d, %r10d  # 城市 j
.LmaxScorejloop:
    cmpl %r12d, %r10d
    jge .LmaxScoreswap
    leaq t3332_cur(%rip), %r8
    movl (%r8,%r10,4), %eax
    addl (%rbx,%r10,4), %eax  # 停留
    xorl %ecx, %ecx  # 上一城市 h
.LmaxScoretloop:
    cmpl %r12d, %ecx
    jge .LmaxScorestore
    cmpl %r10d, %ecx
    je .LmaxScoretnext
    movl (%r8,%rcx,4), %edx
    movq (%r15,%rcx,8), %rsi
    addl (%rsi,%r10,4), %edx  # 从 h 移动到 j
    cmpl %eax, %edx
    jle .LmaxScoretnext
    movl %edx, %eax
.LmaxScoretnext:
    incl %ecx
    jmp .LmaxScoretloop
.LmaxScorestore:
    leaq t3332_next(%rip), %r9
    movl %eax, (%r9,%r10,4)
    incl %r10d
    jmp .LmaxScorejloop
.LmaxScoreswap:
    leaq t3332_cur(%rip), %rdi
    leaq t3332_next(%rip), %rsi
    movl %r12d, %ecx
    rep movsl
    incl %ebp
    jmp .LmaxScoreday
.LmaxScoreanswer:
    leaq t3332_cur(%rip), %r8
    movl (%r8), %eax
    xorl %ecx, %ecx
.LmaxScoreamax:
    incl %ecx
    cmpl %r12d, %ecx
    jge .LmaxScoredone
    movl (%r8,%rcx,4), %edx
    cmpl %eax, %edx
    jle .LmaxScoreamax
    movl %edx, %eax
    jmp .LmaxScoreamax
.LmaxScoredone:
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


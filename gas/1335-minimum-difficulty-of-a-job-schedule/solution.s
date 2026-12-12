# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1335. Minimum Difficulty of a Job Schedule
    # int minDifficulty(int* jobDifficulty, int jobDifficultySize, int d)
    #
    # dp[j][i]：前 i 个任务分成 j 天的最小难度，dp[j][i] = min_p(dp[j-1][p] + max(a[p..i-1]))。
    .equ INF, 1000000000
    .bss
    .balign 16
dp35:
    .zero 3200 * 4
    .text
    .globl minDifficulty
minDifficulty:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx
    movl %esi, %r12d  # n
    movl %edx, %r13d  # d
    cmpl %r13d, %r12d
    jge .LminDifficultygo
    movl $-1, %eax
    jmp .LminDifficultyret
.LminDifficultygo:
    leaq dp35(%rip), %r14
    # dp[0][0] = 0，其余 INF
    xorl %ecx, %ecx
.LminDifficultyz:
    cmpl $3200, %ecx
    jge .LminDifficultyzi
    movl $1000000000, (%r14,%rcx,4)
    incl %ecx
    jmp .LminDifficultyz
.LminDifficultyzi:
    movl $0, (%r14)
    movl $1, %r8d  # day
.LminDifficultydl:
    cmpl %r13d, %r8d
    jg .LminDifficultyfin
    movl %r8d, %r9d  # i 至少 day 个任务
.LminDifficultydi:
    cmpl %r12d, %r9d
    jg .LminDifficultydn
    movl $1000000000, %r10d  # best
    xorl %r11d, %r11d  # curMax
    movl %r9d, %ecx
    decl %ecx  # p = i-1
.LminDifficultydp:
    movl %r8d, %eax
    decl %eax
    cmpl %eax, %ecx
    jl .LminDifficultydpd
    movl (%rbx,%rcx,4), %edx
    cmpl %r11d, %edx
    jle .LminDifficultynmx
    movl %edx, %r11d
.LminDifficultynmx:
    # dp[day-1][p]
    movl %r8d, %eax
    decl %eax
    imull $320, %eax
    addl %ecx, %eax
    movslq %eax, %rax
    movl (%r14,%rax,4), %edx
    cmpl $1000000000, %edx
    jge .LminDifficultydpn
    addl %r11d, %edx
    cmpl %r10d, %edx
    jge .LminDifficultydpn
    movl %edx, %r10d
.LminDifficultydpn:
    decl %ecx
    jmp .LminDifficultydp
.LminDifficultydpd:
    movl %r8d, %eax
    imull $320, %eax
    addl %r9d, %eax
    movslq %eax, %rax
    movl %r10d, (%r14,%rax,4)
    incl %r9d
    jmp .LminDifficultydi
.LminDifficultydn:
    incl %r8d
    jmp .LminDifficultydl
.LminDifficultyfin:
    movl %r13d, %eax
    imull $320, %eax
    addl %r12d, %eax
    movslq %eax, %rax
    movl (%r14,%rax,4), %eax
    cmpl $1000000000, %eax
    jl .LminDifficultyret
    movl $-1, %eax
.LminDifficultyret:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


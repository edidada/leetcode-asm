# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2218. Maximum Value of K Coins From Piles
    # int maxValueOfCoins(int** piles, int pilesSize, int* pilesColSize, int k)
    #
    # 分组背包：dp[j] 表示用 j 枚硬币能取得的最大价值。
    # 对每堆做前缀和，枚举从这堆取 t 枚（只能取顶部）。
    .bss
dp18:
    .zero 2005 * 4
ndp18:
    .zero 2005 * 4
plen18:
    .zero 1 * 4
    .text
    .globl maxValueOfKCoins
maxValueOfKCoins:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    pushq %rbp
    movq %rdi, %rbx  # piles
    movl %esi, %r12d  # pilesSize
    movq %rdx, %r13  # pilesColSize
    movl %ecx, %r14d  # k
    leaq dp18(%rip), %rdi
    xorl %ecx, %ecx
.LmaxValueOfKCoinsz:
    cmpl $2005, %ecx
    jge .LmaxValueOfKCoinszd
    movslq %ecx, %rax
    movl $0, (%rdi,%rax,4)
    leaq ndp18(%rip), %rsi
    movl $0, (%rsi,%rax,4)
    incl %ecx
    jmp .LmaxValueOfKCoinsz
.LmaxValueOfKCoinszd:
    xorl %r15d, %r15d  # 堆下标
.LmaxValueOfKCoinsp:
    cmpl %r12d, %r15d
    jge .LmaxValueOfKCoinspd
    movslq %r15d, %rax
    movq (%rbx,%rax,8), %rbp  # 堆指针
    movl (%r13,%rax,4), %eax  # 长度
    movl %eax, plen18(%rip)
    # ndp = dp
    leaq dp18(%rip), %rdi
    leaq ndp18(%rip), %rsi
    xorl %ecx, %ecx
.LmaxValueOfKCoinscp:
    cmpl %r14d, %ecx
    jg .LmaxValueOfKCoinscpd
    movslq %ecx, %rax
    movl (%rdi,%rax,4), %edx
    movl %edx, (%rsi,%rax,4)
    incl %ecx
    jmp .LmaxValueOfKCoinscp
.LmaxValueOfKCoinscpd:
    # 前缀和逐个累加，t = 1..min(len, k)
    xorl %r8d, %r8d  # pre
    movl $1, %r9d  # t
    xorl %r10d, %r10d  # 堆内下标
.LmaxValueOfKCoinst:
    cmpl plen18(%rip), %r9d
    jg .LmaxValueOfKCoinstd
    cmpl %r14d, %r9d
    jg .LmaxValueOfKCoinstd
    movslq %r10d, %rax
    movl (%rbp,%rax,4), %eax
    addl %eax, %r8d
    # j 从 k 到 t
    movl %r14d, %ecx
.LmaxValueOfKCoinsj:
    cmpl %r9d, %ecx
    jl .LmaxValueOfKCoinsjd
    # ndp[j] = max(ndp[j], dp[j-t] + pre)
    movl %ecx, %eax
    subl %r9d, %eax
    movslq %eax, %rax
    leaq dp18(%rip), %rdi
    movl (%rdi,%rax,4), %edx
    addl %r8d, %edx
    movslq %ecx, %rax
    leaq ndp18(%rip), %rsi
    cmpl (%rsi,%rax,4), %edx
    jle .LmaxValueOfKCoinsjn
    movl %edx, (%rsi,%rax,4)
.LmaxValueOfKCoinsjn:
    decl %ecx
    jmp .LmaxValueOfKCoinsj
.LmaxValueOfKCoinsjd:
    incl %r10d
    incl %r9d
    jmp .LmaxValueOfKCoinst
.LmaxValueOfKCoinstd:
    # dp = ndp
    leaq dp18(%rip), %rdi
    leaq ndp18(%rip), %rsi
    xorl %ecx, %ecx
.LmaxValueOfKCoinscb:
    cmpl %r14d, %ecx
    jg .LmaxValueOfKCoinscbd
    movslq %ecx, %rax
    movl (%rsi,%rax,4), %edx
    movl %edx, (%rdi,%rax,4)
    incl %ecx
    jmp .LmaxValueOfKCoinscb
.LmaxValueOfKCoinscbd:
    incl %r15d
    jmp .LmaxValueOfKCoinsp
.LmaxValueOfKCoinspd:
    leaq dp18(%rip), %rdi
    movslq %r14d, %rax
    movl (%rdi,%rax,4), %eax
    popq %rbp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


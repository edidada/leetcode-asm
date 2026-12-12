# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3652. Best Time to Buy and Sell Stock using Strategy
    # long long maxProfit(int *prices, int pricesSize, int *strategy, int strategySize, int k)
    # 先用前缀和得到原策略的利润，再枚举每个长度为 k 的窗口：
    # 窗口内后 k/2 天改成「卖出」，前 k/2 天改成「持有」，
    # 收益增量 = sum(prices[后半]) - sum(strategy*prices[整个窗口])。
    #
    # System V AMD64 ABI: rdi = prices, esi = pricesSize, rdx = strategy, ecx = strategySize, r8d = k
    .bss
    .balign 8
pf_prices:
    .zero 100005 * 8
pf_strat:
    .zero 100005 * 8
    .text
    .globl maxProfit
maxProfit:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # prices
    movl %esi, %r13d  # n
    movq %rdx, %r14  # strategy
    movl %r8d, %r15d  # k
    leaq pf_prices(%rip), %rbx
    leaq pf_strat(%rip), %r11
    xorl %ecx, %ecx
    xorq %r10, %r10
    xorq %r9, %r9
.LmaxProfitsum:
    cmpl %r13d, %ecx
    jge .LmaxProfitprep
    movslq (%r12,%rcx,4), %rax
    addq %rax, %r10
    movq %r10, (%rbx,%rcx,8)
    movslq (%r14,%rcx,4), %rdx
    imulq %rdx, %rax
    addq %rax, %r9
    movq %r9, (%r11,%rcx,8)
    incl %ecx
    jmp .LmaxProfitsum
.LmaxProfitprep:
    movl %r15d, %eax
    shrl $1, %eax
    movl %eax, %ebp  # half = k / 2
    movslq %r13d, %rsi
    decq %rsi
    movq (%r11,%rsi,8), %r10  # 不修改时的利润
    xorl %ecx, %ecx
.LmaxProfitwloop:
    leal (%rcx,%r15,1), %eax
    cmpl %r13d, %eax
    jg .LmaxProfitdone
    decl %eax  # end = s + k - 1
    movslq %eax, %rsi
    movq (%rbx,%rsi,8), %r9  # P[end]
    movq (%r11,%rsi,8), %r8  # SP[end]
    movl %ecx, %edi
    addl %ebp, %edi
    subl $1, %edi  # s + half - 1
    js .LmaxProfitno_p
    movslq %edi, %rdi
    subq (%rbx,%rdi,8), %r9
.LmaxProfitno_p:
    movl %ecx, %edi
    subl $1, %edi  # s - 1
    js .LmaxProfitno_sp
    movslq %edi, %rdi
    subq (%r11,%rdi,8), %r8
.LmaxProfitno_sp:
    subq %r8, %r9  # delta
    movslq %r13d, %rsi
    decq %rsi
    movq (%r11,%rsi,8), %rax
    addq %r9, %rax  # base + delta
    cmpq %r10, %rax
    jle .LmaxProfitnext
    movq %rax, %r10
.LmaxProfitnext:
    incl %ecx
    jmp .LmaxProfitwloop
.LmaxProfitdone:
    movq %r10, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


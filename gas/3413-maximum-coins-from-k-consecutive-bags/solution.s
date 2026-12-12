# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3413. Maximum Coins From K Consecutive Bags
    # long long maximumCoins(int **coins, int coinsSize, int *coinsColSize, int k)
    # 固定长度 k 的窗口总收益 F(x) 关于起点 x 是分段线性的，转折点只可能是
    # 某个区间的左端点 l_i 或 r_i - k + 1。枚举这 2n 个候选起点并直接累加
    # 各区间与窗口的重叠长度，取最大值。
    #
    # System V AMD64 ABI: rdi = coins, esi = coinsSize, rdx = coinsColSize, ecx = k
    .text
    .globl maximumCoins
maximumCoins:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $16, %rsp
    movl %esi, %r12d  # m
    movslq %ecx, %r13  # k
    movq %rdi, %r14  # coins
    movq $0, (%rsp)  # best
    xorl %ebx, %ebx  # i
.LmaximumCoinscand_loop:
    cmpl %r12d, %ebx
    jge .LmaximumCoinsdone
    movq (%r14,%rbx,8), %r8
    movslq (%r8), %r15  # l_i
    movslq 4(%r8), %rbp  # r_i
    movq %r15, %rdi
    call mc_eval
    cmpq (%rsp), %rax
    jle .LmaximumCoinstry2
    movq %rax, (%rsp)
.LmaximumCoinstry2:
    movq %rbp, %rdi
    subq %r13, %rdi
    incq %rdi  # x = r_i - k + 1
    call mc_eval
    cmpq (%rsp), %rax
    jle .LmaximumCoinsnext
    movq %rax, (%rsp)
.LmaximumCoinsnext:
    incl %ebx
    jmp .LmaximumCoinscand_loop
.LmaximumCoinsdone:
    movq (%rsp), %rax
    addq $16, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    # 计算窗口 [x, x + k - 1] 的收益；rdi = x，r14 = coins，r12d = m，r13 = k
mc_eval:
    xorl %eax, %eax
    xorl %ecx, %ecx
    leaq -1(%rdi,%r13,1), %rsi  # end = x + k - 1
.Lmc_evalev_loop:
    cmpl %r12d, %ecx
    jge .Lmc_evalev_done
    movq (%r14,%rcx,8), %r8
    movslq (%r8), %r9  # l
    movslq 4(%r8), %r10  # r
    movq %r9, %r11
    cmpq %rdi, %r11
    jge .Lmc_evallo_ok
    movq %rdi, %r11  # lo = max(l, x)
.Lmc_evallo_ok:
    movq %r10, %rdx
    cmpq %rsi, %rdx
    jle .Lmc_evalhi_ok
    movq %rsi, %rdx  # hi = min(r, end)
.Lmc_evalhi_ok:
    subq %r11, %rdx
    js .Lmc_evalev_next
    incq %rdx  # 重叠长度
    movslq 8(%r8), %r11  # 每个位置的收益
    imulq %r11, %rdx
    addq %rdx, %rax
.Lmc_evalev_next:
    incl %ecx
    jmp .Lmc_evalev_loop
.Lmc_evalev_done:
    ret
    .section .note.GNU-stack,"",@progbits


# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3592. Inverse Coin Change
    # int *findCoins(int *numWays, int numWaysSize, int *returnSize)
    # 从小到大推导面额。用已确定的面额做完全背包得到 dp[i]：
    #   - 若 dp[i] == numWays[i-1]，说明 i 不是新面额；
    #   - 若 dp[i] <  numWays[i-1]，说明 i 必须是一个新面额，加入后更新 dp；
    #   - 若 dp[i] >  numWays[i-1]，无解。
    # 所有 dp 值做上限截断，避免无解输入时溢出。
    #
    # System V AMD64 ABI: rdi = numWays, esi = numWaysSize, rdx = returnSize
    .equ INV_CAP, 0x1000000000000000
    .bss
    .balign 8
inv_dp:
    .zero 105 * 8
    .balign 4
inv_coins:
    .zero 105 * 4
    .text
    .globl findCoins
findCoins:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # numWays
    movl %esi, %r13d  # n
    movq %rdx, %r14  # returnSize
    leaq inv_dp(%rip), %r15
    leaq inv_coins(%rip), %rbx
    xorl %r8d, %r8d  # 面额数量
    movq $1152921504606846976, %r10
    movq $1, (%r15)  # dp[0] = 1
    movl $1, %ecx
.LfindCoinsclr:
    cmpl %r13d, %ecx
    jg .LfindCoinsclr_done
    movq $0, (%r15,%rcx,8)
    incl %ecx
    jmp .LfindCoinsclr
.LfindCoinsclr_done:
    movl $1, %ecx  # 当前金额 a
.LfindCoinsloop:
    cmpl %r13d, %ecx
    jg .LfindCoinssuccess
    movslq -4(%r12,%rcx,4), %r9  # expected
    movq (%r15,%rcx,8), %rax
    cmpq %r9, %rax
    je .LfindCoinsnext
    jg .LfindCoinsinvalid
    # dp[a] < expected，a 必须成为新面额
    movl %ecx, (%rbx,%r8,4)
    incl %r8d
    movl %ecx, %edx  # j = a
.LfindCoinsupd:
    cmpl %r13d, %edx
    jg .LfindCoinsverify
    movq (%r15,%rdx,8), %rax
    movq %rdx, %rsi
    subq %rcx, %rsi
    addq (%r15,%rsi,8), %rax
    cmpq %r10, %rax
    jle .LfindCoinsstore
    movq %r10, %rax
.LfindCoinsstore:
    movq %rax, (%r15,%rdx,8)
    incl %edx
    jmp .LfindCoinsupd
.LfindCoinsverify:
    movq (%r15,%rcx,8), %rax
    cmpq %r9, %rax
    jne .LfindCoinsinvalid
.LfindCoinsnext:
    incl %ecx
    jmp .LfindCoinsloop
.LfindCoinssuccess:
    movl %r8d, (%r14)
    leaq inv_coins(%rip), %rax
    jmp .LfindCoinsret
.LfindCoinsinvalid:
    movl $0, (%r14)
    leaq inv_coins(%rip), %rax
.LfindCoinsret:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


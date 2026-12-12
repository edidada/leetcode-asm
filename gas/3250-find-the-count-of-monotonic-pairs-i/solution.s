# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3250. Find the Count of Monotonic Pairs I
    # int countOfPairs(int *nums, int numsSize)
    # 令 a 非降、b 非增且 a[i] + b[i] = nums[i]。
    # 由于 b[i] = nums[i] - a[i]，b 非增等价于
    #   a[i] - a[i-1] >= nums[i] - nums[i-1]。
    # 设 dp[i][v] 表示 a[i] = v 的方案数，转移为
    #   dp[i][v] = sum(dp[i-1][u])，u <= min(nums[i-1], v - d)。
    # 用前缀和优化到 O(numsSize * max(nums))，结果模 1e9+7。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .bss
    .balign 4
dp_prev:
    .zero 1005 * 4
dp_cur:
    .zero 1005 * 4
pref_sum:
    .zero 1005 * 4
    .text
    .globl countOfPairs
countOfPairs:
    pushq %r12
    pushq %r13
    pushq %r14
    movq %rdi, %r12
    movl %esi, %r13d
    testl %r13d, %r13d
    jle .LcountOfPairszero
    # 清空静态数组
    leaq dp_prev(%rip), %rdi
    xorl %eax, %eax
    movl $1005, %ecx
    rep stosl
    leaq dp_cur(%rip), %rdi
    xorl %eax, %eax
    movl $1005, %ecx
    rep stosl
    leaq pref_sum(%rip), %rdi
    xorl %eax, %eax
    movl $1005, %ecx
    rep stosl
    # 初始：a[0] = v，v = 0..nums[0]
    movl (%r12), %r8d
    leaq dp_prev(%rip), %rdi
    xorl %ecx, %ecx
.LcountOfPairsbase:
    cmpl %r8d, %ecx
    jg .LcountOfPairsbase_done
    movl $1, (%rdi,%rcx,4)
    incl %ecx
    jmp .LcountOfPairsbase
.LcountOfPairsbase_done:
    movl $1, %r14d  # i
.LcountOfPairsloop:
    cmpl %r13d, %r14d
    jge .LcountOfPairsanswer
    movl -4(%r12,%r14,4), %r8d  # nums[i-1]
    movl (%r12,%r14,4), %r9d  # nums[i]
    # pref_sum[k+1] = sum(dp_prev[0..k])
    leaq dp_prev(%rip), %rdi
    leaq pref_sum(%rip), %rsi
    xorl %ecx, %ecx
    xorl %eax, %eax
.LcountOfPairsprefix:
    cmpl %r8d, %ecx
    jg .LcountOfPairsprefix_done
    addl (%rdi,%rcx,4), %eax
    cmpl $1000000007, %eax
    jb .LcountOfPairsprefix_ok
    subl $1000000007, %eax
.LcountOfPairsprefix_ok:
    movl %eax, 4(%rsi,%rcx,4)
    incl %ecx
    jmp .LcountOfPairsprefix
.LcountOfPairsprefix_done:
    movl $0, (%rsi)
    movl %r9d, %r10d
    subl %r8d, %r10d  # d = nums[i] - nums[i-1]
    jns .LcountOfPairsd_ok
    xorl %r10d, %r10d  # a 非降要求 u <= v，等价于 d >= 0
.LcountOfPairsd_ok:
    xorl %ecx, %ecx
    leaq dp_cur(%rip), %rdi
.LcountOfPairsvalue:
    cmpl %r9d, %ecx
    jg .LcountOfPairsvalues_done
    movl %ecx, %eax
    subl %r10d, %eax  # limit = v - d
    cmpl %r8d, %eax
    jle .LcountOfPairslimit_ok
    movl %r8d, %eax
.LcountOfPairslimit_ok:
    testl %eax, %eax
    js .LcountOfPairszero_value
    leaq pref_sum(%rip), %rsi
    movl 4(%rsi,%rax,4), %eax
    jmp .LcountOfPairsstore
.LcountOfPairszero_value:
    xorl %eax, %eax
.LcountOfPairsstore:
    movl %eax, (%rdi,%rcx,4)
    incl %ecx
    jmp .LcountOfPairsvalue
.LcountOfPairsvalues_done:
    # dp_prev = dp_cur（只需复制 0..nums[i]）
    leaq dp_cur(%rip), %rsi
    leaq dp_prev(%rip), %rdi
    xorl %ecx, %ecx
.LcountOfPairscopy:
    cmpl %r9d, %ecx
    jg .LcountOfPairscopy_done
    movl (%rsi,%rcx,4), %eax
    movl %eax, (%rdi,%rcx,4)
    incl %ecx
    jmp .LcountOfPairscopy
.LcountOfPairscopy_done:
    incl %r14d
    jmp .LcountOfPairsloop
.LcountOfPairsanswer:
    movl -4(%r12,%r13,4), %r8d  # nums[n-1]
    leaq dp_prev(%rip), %rdi
    xorl %ecx, %ecx
    xorl %eax, %eax
.LcountOfPairssum_loop:
    cmpl %r8d, %ecx
    jg .LcountOfPairssum_done
    movslq (%rdi,%rcx,4), %rdx
    addq %rdx, %rax
    incl %ecx
    jmp .LcountOfPairssum_loop
.LcountOfPairssum_done:
    movq $1000000007, %rcx
    xorl %edx, %edx
    divq %rcx
    movl %edx, %eax
    jmp .LcountOfPairsret
.LcountOfPairszero:
    xorl %eax, %eax
.LcountOfPairsret:
    popq %r14
    popq %r13
    popq %r12
    ret
    .section .note.GNU-stack,"",@progbits


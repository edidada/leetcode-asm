# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3574. Maximize Subarray GCD Score
    # long long maxGCDScore(int *nums, int numsSize, int k)
    # 枚举所有子数组。设子数组 GCD 为 g，每个数含因子 2 的个数为 c[i]，
    # 其中最小值为 m、出现次数为 t。只有把 t 个“2 因子最少”的数全部翻倍，
    # GCD 才能从 g 变成 2g；因此 t <= k 时得分为 len*2g，否则为 len*g。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k
    .bss
    .balign 4
gcd_twos:
    .zero 1600 * 4
    .text
    .globl maxGCDScore
maxGCDScore:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    movl %edx, %r14d  # k
    leaq gcd_twos(%rip), %r15
    xorl %ecx, %ecx
.LmaxGCDScorepre:
    cmpl %r13d, %ecx
    jge .LmaxGCDScorepre_done
    movl (%r12,%rcx,4), %eax
    xorl %edx, %edx
.LmaxGCDScorecnt2:
    testb $1, %al
    jnz .LmaxGCDScorestore2
    shrl $1, %eax
    incl %edx
    jmp .LmaxGCDScorecnt2
.LmaxGCDScorestore2:
    movl %edx, (%r15,%rcx,4)
    incl %ecx
    jmp .LmaxGCDScorepre
.LmaxGCDScorepre_done:
    xorl %ebp, %ebp  # 最优得分
    xorl %ebx, %ebx  # 左端点
.LmaxGCDScoreouter:
    cmpl %r13d, %ebx
    jge .LmaxGCDScoredone
    xorl %r8d, %r8d  # 当前 GCD
    movl $2147483647, %r9d  # 最小 2 因子个数
    xorl %r10d, %r10d  # 最小值出现次数
    movl %ebx, %ecx  # 右端点
.LmaxGCDScoreinner:
    cmpl %r13d, %ecx
    jge .LmaxGCDScorenext_outer
    # g = gcd(g, nums[r])
    movl %r8d, %eax
    movl (%r12,%rcx,4), %esi
.LmaxGCDScoregcd:
    testl %esi, %esi
    jz .LmaxGCDScoregcd_done
    xorl %edx, %edx
    divl %esi
    movl %esi, %eax
    movl %edx, %esi
    jmp .LmaxGCDScoregcd
.LmaxGCDScoregcd_done:
    movl %eax, %r8d
    movl (%r15,%rcx,4), %edi
    cmpl %r9d, %edi
    jge .LmaxGCDScorecmp_min
    movl %edi, %r9d
    movl $1, %r10d
    jmp .LmaxGCDScorescore
.LmaxGCDScorecmp_min:
    jne .LmaxGCDScorescore
    incl %r10d
.LmaxGCDScorescore:
    movl %r8d, %eax
    cmpl %r14d, %r10d
    jg .LmaxGCDScoreval_ready
    addl %eax, %eax  # t <= k，可以翻倍 GCD
.LmaxGCDScoreval_ready:
    movl %ecx, %esi
    subl %ebx, %esi
    incl %esi  # 子数组长度
    movslq %esi, %rsi
    imulq %rsi, %rax
    cmpq %rbp, %rax
    jle .LmaxGCDScoreno_best
    movq %rax, %rbp
.LmaxGCDScoreno_best:
    incl %ecx
    jmp .LmaxGCDScoreinner
.LmaxGCDScorenext_outer:
    incl %ebx
    jmp .LmaxGCDScoreouter
.LmaxGCDScoredone:
    movq %rbp, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits


# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3426. Manhattan Distances of All Arrangements of Pieces
    # int distanceSum(int m, int n, int k)
    # Sum of Manhattan distances over all pairs of cells in an m x n grid is
    #   n^2 * (m^3 - m) / 6 + m^2 * (n^3 - n) / 6
    # Every fixed pair of cells occurs in C(m*n-2, k-2) arrangements, so the
    # answer is that sum multiplied by the binomial coefficient modulo 1e9+7.
    #
    # System V AMD64 ABI: edi = m, esi = n, edx = k, return value eax
    .text
    .globl distanceSum
distanceSum:
    cmpl $2, %edx
    jl .LdistanceSumzero
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %edi, %r12d  # m
    movl %esi, %r13d  # n
    movl %edx, %r14d  # k
    movq $1000000007, %r15  # MOD
    # N = m * n - 2
    movl %r12d, %eax
    imulq %r13, %rax
    subq $2, %rax
    movq %rax, %rbx  # N
    # K = k - 2, reject K > N
    movl %r14d, %ebp
    subl $2, %ebp
    js .LdistanceSumzero_pop
    movslq %ebp, %rbp
    cmpq %rbx, %rbp
    ja .LdistanceSumzero_pop
    # numerator and denominator of C(N, K)
    movq $1, %r8  # num
    movq $1, %r9  # den
    xorl %ecx, %ecx
.LdistanceSumcomb_loop:
    incq %rcx
    cmpq %rbp, %rcx
    ja .LdistanceSumcomb_done
    movq %rbx, %rax
    subq %rbp, %rax
    addq %rcx, %rax  # N - K + i
    xorl %edx, %edx
    divq %r15
    movq %rdx, %rax
    imulq %rax, %r8
    movq %r8, %rax
    xorl %edx, %edx
    divq %r15
    movq %rdx, %r8  # num = num * term % MOD
    movq %r9, %rax
    imulq %rcx, %rax
    xorl %edx, %edx
    divq %r15
    movq %rdx, %r9  # den = den * i % MOD
    jmp .LdistanceSumcomb_loop
.LdistanceSumcomb_done:
    movq %r9, %rdi
    movl $1000000005, %esi  # MOD - 2
    call modpow
    imulq %rax, %r8
    movq %r8, %rax
    xorl %edx, %edx
    divq %r15
    movq %rdx, %r14  # comb
    # term1 = n^2 * ((m^3 - m) / 6)
    movl %r12d, %eax
    imulq %rax, %rax
    imulq %r12, %rax
    subq %r12, %rax
    xorl %edx, %edx
    movl $6, %ecx
    divq %rcx
    xorl %edx, %edx
    divq %r15
    movq %rdx, %r10  # A mod MOD
    movl %r13d, %eax
    imulq %rax, %rax  # n^2
    xorl %edx, %edx
    divq %r15
    movq %rdx, %rax
    imulq %r10, %rax
    xorl %edx, %edx
    divq %r15
    movq %rdx, %r10  # term1
    # term2 = m^2 * ((n^3 - n) / 6)
    movl %r13d, %eax
    imulq %rax, %rax
    imulq %r13, %rax
    subq %r13, %rax
    xorl %edx, %edx
    movl $6, %ecx
    divq %rcx
    xorl %edx, %edx
    divq %r15
    movq %rdx, %r11  # B mod MOD
    movl %r12d, %eax
    imulq %rax, %rax  # m^2
    xorl %edx, %edx
    divq %r15
    movq %rdx, %rax
    imulq %r11, %rax
    xorl %edx, %edx
    divq %r15
    movq %rdx, %r11  # term2
    # total = (term1 + term2) % MOD
    movq %r10, %rax
    addq %r11, %rax
    xorl %edx, %edx
    divq %r15
    movq %rdx, %rax
    # answer = total * comb % MOD
    imulq %r14, %rax
    xorl %edx, %edx
    divq %r15
    movl %edx, %eax
    jmp .LdistanceSumout
.LdistanceSumzero_pop:
    xorl %eax, %eax
.LdistanceSumout:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
.LdistanceSumzero:
    xorl %eax, %eax
    ret
    # rax = base ^ exp mod 1e9+7
    # rdi = base, esi = exp; preserves r8 and r9
modpow:
    movq $1000000007, %r10
    movq $1, %r11
    movl %esi, %ecx
.Lmodpowmp_loop:
    testl %ecx, %ecx
    jz .Lmodpowmp_done
    testl $1, %ecx
    jz .Lmodpowmp_square
    movq %r11, %rax
    imulq %rdi, %rax
    xorl %edx, %edx
    divq %r10
    movq %rdx, %r11
.Lmodpowmp_square:
    imulq %rdi, %rdi
    movq %rdi, %rax
    xorl %edx, %edx
    divq %r10
    movq %rdx, %rdi
    shrl $1, %ecx
    jmp .Lmodpowmp_loop
.Lmodpowmp_done:
    movq %r11, %rax
    ret
    .section .note.GNU-stack,"",@progbits


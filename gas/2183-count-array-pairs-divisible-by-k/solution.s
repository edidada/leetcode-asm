# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2183. Count Array Pairs Divisible by K
    # long long countPairs(int* nums, int numsSize, int k)
    #
    # a*b 能被 k 整除 <=> b 是 k/gcd(a,k) 的倍数。
    # 先 sieve 出「值域内每个 d 的倍数个数」，再逐元素查表，减去自配对后除 2。
    .bss
cnt3:
    .zero 100005 * 4
mul3:
    .zero 100005 * 4
    .text
    # gcd(edi, esi) -> eax
gcd3:
    movl %edi, %eax
    movl %esi, %ecx
.Lgcd3g:
    testl %ecx, %ecx
    jz .Lgcd3gd
    xorl %edx, %edx
    divl %ecx
    movl %ecx, %eax
    movl %edx, %ecx
    jmp .Lgcd3g
.Lgcd3gd:
    ret
    .globl countPairs
countPairs:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    pushq %rbp
    movq %rdi, %rbx
    movl %esi, %r12d  # n
    movl %edx, %r13d  # k
    # 清表
    leaq cnt3(%rip), %rdi
    xorl %ecx, %ecx
.LcountPairsz:
    cmpl $100001, %ecx
    jge .LcountPairszd
    movslq %ecx, %rax
    movl $0, (%rdi,%rax,4)
    incl %ecx
    jmp .LcountPairsz
.LcountPairszd:
    # 统计值出现次数
    xorl %ecx, %ecx
.LcountPairsc:
    cmpl %r12d, %ecx
    jge .LcountPairscd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %edx
    movslq %edx, %rdx
    leaq cnt3(%rip), %rdi
    incl (%rdi,%rdx,4)
    incl %ecx
    jmp .LcountPairsc
.LcountPairscd:
    # mul3[d] = Σ cnt3[d], cnt3[2d], ...
    leaq mul3(%rip), %rdi
    leaq cnt3(%rip), %rsi
    movl $1, %ecx
.LcountPairsd:
    cmpl $100000, %ecx
    jg .LcountPairsdd
    xorl %r8d, %r8d
    movl %ecx, %r9d
.LcountPairsm:
    cmpl $100000, %r9d
    jg .LcountPairsmd
    movslq %r9d, %rax
    addl (%rsi,%rax,4), %r8d
    addl %ecx, %r9d
    jmp .LcountPairsm
.LcountPairsmd:
    movslq %ecx, %rax
    movl %r8d, (%rdi,%rax,4)
    incl %ecx
    jmp .LcountPairsd
.LcountPairsdd:
    xorq %r14, %r14  # 有序对总数
    xorq %r15, %r15  # 自配对个数
    xorl %ebp, %ebp
.LcountPairse:
    cmpl %r12d, %ebp
    jge .LcountPairsed
    movslq %ebp, %rax
    movl (%rbx,%rax,4), %edi
    movl %r13d, %esi
    call gcd3
    movl %r13d, %ecx
    xorl %edx, %edx
    movl %eax, %r8d
    movl %ecx, %eax
    divl %r8d  # k / gcd
    movslq %eax, %rax
    leaq mul3(%rip), %rdi
    movslq (%rdi,%rax,4), %rdx
    addq %rdx, %r14
    # 自配对：a*a % k == 0
    movslq %ebp, %rax
    movslq (%rbx,%rax,4), %r8
    imulq %r8, %r8
    movq %r8, %rax
    xorl %edx, %edx
    movslq %r13d, %r9
    divq %r9
    testl %edx, %edx
    jnz .LcountPairsnx
    incq %r15
.LcountPairsnx:
    incl %ebp
    jmp .LcountPairse
.LcountPairsed:
    subq %r15, %r14
    shrq $1, %r14
    movq %r14, %rax
    popq %rbp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


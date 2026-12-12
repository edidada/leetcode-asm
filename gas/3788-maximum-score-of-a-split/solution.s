# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3788. Maximum Score of a Split
    # long long maximumScore(int *nums, int numsSize)
    # 预处理后缀最小值，再边扫边累加前缀和，逐切分点取 prefixSum - suffixMin 的最大值。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .bss
    .balign 8
suf_min:
    .zero 100005 * 8
    .text
    .globl maximumScore
maximumScore:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    leaq suf_min(%rip), %r14
    movslq %r13d, %rax
    decq %rax
    movslq (%r12,%rax,4), %r8
    movq %r8, (%r14,%rax,8)
    decq %rax
.LmaximumScoreback:
    testq %rax, %rax
    js .LmaximumScoreprep
    movslq (%r12,%rax,4), %r8
    movq 8(%r14,%rax,8), %r9
    cmpq %r9, %r8
    jge .LmaximumScorekeep
    movq %r8, %r9
.LmaximumScorekeep:
    movq %r9, (%r14,%rax,8)
    decq %rax
    jmp .LmaximumScoreback
.LmaximumScoreprep:
    xorq %r8, %r8  # 前缀和
    movq $9223372036854775808, %r9  # 答案初值
    xorl %ecx, %ecx
.LmaximumScoreloop:
    movl %r13d, %eax
    decl %eax
    cmpl %eax, %ecx
    jge .LmaximumScorefin
    movslq %ecx, %rax
    movslq (%r12,%rax,4), %rdx
    addq %rdx, %r8
    movq 8(%r14,%rax,8), %rdx
    movq %r8, %r10
    subq %rdx, %r10
    cmpq %r9, %r10
    jle .LmaximumScorenext
    movq %r10, %r9
.LmaximumScorenext:
    incl %ecx
    jmp .LmaximumScoreloop
.LmaximumScorefin:
    movq %r9, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


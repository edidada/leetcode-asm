# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1220. Count Vowels Permutation
    # int countVowelPermutation(int n)
    #
    # dp 记录「以某个元音结尾」的串数，按允许的后继转移：
    #   a -> e;  e -> a,i;  i -> a,e,o,u;  o -> i,u;  u -> a
    # 反推新状态：na = e+i+u, ne = a+i, ni = e+o, no = i, nu = i+o
    .bss
    .balign 8
cv_n:
    .zero 1 * 4
cv_step:
    .zero 1 * 4
    .text
    .globl countVowelPermutation
countVowelPermutation:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %edi, cv_n(%rip)
    movq $1, %r8  # a
    movq $1, %r9  # e
    movq $1, %r10  # i
    movq $1, %r11  # o
    movq $1, %rbx  # u
    movl $1, cv_step(%rip)
    movq $1000000007, %r13
.LcountVowelPermutationl:
    movl cv_step(%rip), %eax
    cmpl cv_n(%rip), %eax
    jge .LcountVowelPermutationdone
    movq %r9, %r12
    addq %r10, %r12
    addq %rbx, %r12
    movq %r12, %rax
    xorl %edx, %edx
    divq %r13
    movq %rdx, %r12
    movq %r8, %r14
    addq %r10, %r14
    movq %r14, %rax
    xorl %edx, %edx
    divq %r13
    movq %rdx, %r14
    movq %r9, %r15
    addq %r11, %r15
    movq %r15, %rax
    xorl %edx, %edx
    divq %r13
    movq %rdx, %r15
    movq %r10, %rcx
    movq %r10, %rsi
    addq %r11, %rsi
    movq %rsi, %rax
    xorl %edx, %edx
    divq %r13
    movq %rdx, %rsi
    movq %r12, %r8
    movq %r14, %r9
    movq %r15, %r10
    movq %rcx, %r11
    movq %rsi, %rbx
    incl cv_step(%rip)
    jmp .LcountVowelPermutationl
.LcountVowelPermutationdone:
    movq %r8, %rax
    addq %r9, %rax
    addq %r10, %rax
    addq %r11, %rax
    addq %rbx, %rax
    xorl %edx, %edx
    divq %r13
    movq %rdx, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


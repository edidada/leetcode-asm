# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1010. Pairs of Songs With Total Durations Divisible by 60
    # int numPairsDivisibleBy60(int* time, int timeSize)
    #
    # 按模 60 分组计数，当前余数 r 的配对余数是 (60-r)%60。
    .bss
    .balign 4
mods:
    .zero 60 * 4
    .text
    .globl numPairsDivisibleBy60
numPairsDivisibleBy60:
    pushq %rbx
    movq %rdi, %rbx
    leaq mods(%rip), %rdi
    xorl %eax, %eax
    movl $60, %ecx
    rep stosl
    movl %esi, %r8d
    xorl %r9d, %r9d
    xorl %r10d, %r10d
.LnumPairsDivisibleBy60l:
    cmpl %r8d, %r9d
    jge .LnumPairsDivisibleBy60d
    movslq %r9d, %rax
    movl (%rbx,%rax,4), %eax
    xorl %edx, %edx
    movl $60, %ecx
    divl %ecx
    movl $60, %ecx
    subl %edx, %ecx
    cmpl $60, %ecx
    jne .LnumPairsDivisibleBy60k
    xorl %ecx, %ecx
.LnumPairsDivisibleBy60k:
    movslq %ecx, %rcx
    leaq mods(%rip), %rsi
    addl (%rsi,%rcx,4), %r10d
    movslq %edx, %rdx
    incl (%rsi,%rdx,4)
    incl %r9d
    jmp .LnumPairsDivisibleBy60l
.LnumPairsDivisibleBy60d:
    movl %r10d, %eax
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


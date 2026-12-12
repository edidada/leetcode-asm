# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2101. Detonate the Maximum Bombs
    # int maximumDetonation(int** bombs, int bombsSize, int* bombsColSize)
    #
    # 以每个炸弹为起点做 BFS：i 能引爆 j 当且仅当 (dx^2+dy^2) <= r_i^2，取可达数的最大值。
    .bss
vis01:
    .zero 128 * 4
q01:
    .zero 128 * 4
row01:
    .zero 1 * 8
xu01:
    .zero 1 * 4
yu01:
    .zero 1 * 4
r201:
    .zero 1 * 8
v01:
    .zero 1 * 4
head01:
    .zero 1 * 4
tail01:
    .zero 1 * 4
cnt01:
    .zero 1 * 4
    .text
    .globl maximumDetonation
maximumDetonation:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx
    movl %esi, %r12d
    xorl %r13d, %r13d  # i
    xorl %r14d, %r14d  # best
.LmaximumDetonationouter:
    cmpl %r12d, %r13d
    jge .LmaximumDetonationdone
    leaq vis01(%rip), %rcx
    xorl %edx, %edx
.LmaximumDetonationcv:
    cmpl %r12d, %edx
    jge .LmaximumDetonationcvd
    movslq %edx, %rax
    movl $0, (%rcx,%rax,4)
    incl %edx
    jmp .LmaximumDetonationcv
.LmaximumDetonationcvd:
    movslq %r13d, %rax
    movl $1, (%rcx,%rax,4)
    leaq q01(%rip), %rcx
    movl %r13d, (%rcx)
    movl $0, head01(%rip)
    movl $1, tail01(%rip)
    movl $1, cnt01(%rip)
.LmaximumDetonationbfs:
    movl head01(%rip), %eax
    cmpl tail01(%rip), %eax
    jge .LmaximumDetonationbfsd
    leaq q01(%rip), %rcx
    movslq %eax, %rdx
    movl (%rcx,%rdx,4), %r15d
    incl %eax
    movl %eax, head01(%rip)
    movslq %r15d, %rdx
    movq (%rbx,%rdx,8), %rax
    movq %rax, row01(%rip)
    movl (%rax), %ecx
    movl %ecx, xu01(%rip)
    movl 4(%rax), %ecx
    movl %ecx, yu01(%rip)
    movslq 8(%rax), %rcx
    imulq %rcx, %rcx
    movq %rcx, r201(%rip)
    movl $0, v01(%rip)
.LmaximumDetonationinner:
    movl v01(%rip), %eax
    cmpl %r12d, %eax
    jge .LmaximumDetonationbfs
    movslq %eax, %rdx
    leaq vis01(%rip), %r8
    cmpl $0, (%r8,%rdx,4)
    jne .LmaximumDetonationnextv
    movq (%rbx,%rdx,8), %rax
    movslq (%rax), %r9
    movslq xu01(%rip), %r10
    subq %r10, %r9
    imulq %r9, %r9
    movslq 4(%rax), %r11
    movslq yu01(%rip), %r10
    subq %r10, %r11
    imulq %r11, %r11
    addq %r11, %r9
    cmpq r201(%rip), %r9
    jg .LmaximumDetonationnextv
    movl $1, (%r8,%rdx,4)
    leaq q01(%rip), %r8
    movslq tail01(%rip), %rdx
    movl v01(%rip), %eax
    movl %eax, (%r8,%rdx,4)
    incl tail01(%rip)
    incl cnt01(%rip)
.LmaximumDetonationnextv:
    incl v01(%rip)
    jmp .LmaximumDetonationinner
.LmaximumDetonationbfsd:
    movl cnt01(%rip), %eax
    cmpl %r14d, %eax
    jle .LmaximumDetonationnx
    movl %eax, %r14d
.LmaximumDetonationnx:
    incl %r13d
    jmp .LmaximumDetonationouter
.LmaximumDetonationdone:
    movl %r14d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


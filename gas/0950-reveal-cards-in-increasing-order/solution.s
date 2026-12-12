# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 950. Reveal Cards In Increasing Order
    # int* deckRevealedIncreasing(int* deck, int deckSize, int* returnSize)
    #
    # 把牌升序排序后，用「下标队列」反向模拟：依次把当前最小牌放到队首下标，
    # 再把下一个下标移到队尾。
    .equ MAXN, 1024
    .bss
    .balign 4
srt:
    .zero 1024 * 4
ans:
    .zero 1024 * 4
q:
    .zero 1024 * 4
    .text
    .globl deckRevealedIncreasing
deckRevealedIncreasing:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movq %rdx, %r13
    # 复制到 srt 并插入排序
    leaq srt(%rip), %rdi
    xorl %ecx, %ecx
.LdeckRevealedIncreasingcp:
    cmpl %r12d, %ecx
    jge .LdeckRevealedIncreasingcpd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %edx
    movl %edx, (%rdi,%rax,4)
    incl %ecx
    jmp .LdeckRevealedIncreasingcp
.LdeckRevealedIncreasingcpd:
    movl $1, %ecx
.LdeckRevealedIncreasingsi:
    cmpl %r12d, %ecx
    jge .LdeckRevealedIncreasingsid
    movslq %ecx, %rax
    movl (%rdi,%rax,4), %edx
    movl %ecx, %r8d
    decl %r8d
.LdeckRevealedIncreasingsj:
    testl %r8d, %r8d
    js .LdeckRevealedIncreasingplace
    movslq %r8d, %rax
    movl (%rdi,%rax,4), %r9d
    cmpl %edx, %r9d
    jle .LdeckRevealedIncreasingplace
    movl %r8d, %eax
    incl %eax
    movslq %eax, %rax
    movl %r9d, (%rdi,%rax,4)
    decl %r8d
    jmp .LdeckRevealedIncreasingsj
.LdeckRevealedIncreasingplace:
    movl %r8d, %eax
    incl %eax
    movslq %eax, %rax
    movl %edx, (%rdi,%rax,4)
    incl %ecx
    jmp .LdeckRevealedIncreasingsi
.LdeckRevealedIncreasingsid:
    # 下标队列 0..n-1
    leaq q(%rip), %r14
    xorl %ecx, %ecx
.LdeckRevealedIncreasingqinit:
    cmpl %r12d, %ecx
    jge .LdeckRevealedIncreasingqinitd
    movslq %ecx, %rax
    movl %ecx, (%r14,%rax,4)
    incl %ecx
    jmp .LdeckRevealedIncreasingqinit
.LdeckRevealedIncreasingqinitd:
    xorl %r15d, %r15d  # head
    movl %r12d, %ebp  # tail
    leaq srt(%rip), %rdi
    leaq ans(%rip), %rsi
    xorl %r8d, %r8d  # 已放置
.LdeckRevealedIncreasingput:
    cmpl %r12d, %r8d
    jge .LdeckRevealedIncreasingputd
    movslq %r15d, %rax
    movl (%r14,%rax,4), %ecx
    incl %r15d
    movslq %r8d, %rax
    movl (%rdi,%rax,4), %edx
    movslq %ecx, %rcx
    movl %edx, (%rsi,%rcx,4)
    # 队首下标移到队尾
    cmpl %ebp, %r15d
    jge .LdeckRevealedIncreasingnmis
    movslq %r15d, %rax
    movl (%r14,%rax,4), %ecx
    incl %r15d
    movslq %ebp, %rax
    movl %ecx, (%r14,%rax,4)
    incl %ebp
.LdeckRevealedIncreasingnmis:
    incl %r8d
    jmp .LdeckRevealedIncreasingput
.LdeckRevealedIncreasingputd:
    movl %r12d, (%r13)
    movq %rsi, %rax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


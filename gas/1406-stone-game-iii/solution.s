# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1406. Stone Game III
    # char* stoneGameIII(int* stoneValue, int stoneValueSize)
    #
    # dp[i] = 从第 i 堆开始、当前玩家能拿到的「分差」最大值：
    # dp[i] = max_{k=1..3} (v[i..i+k-1] - dp[i+k])
    .bss
    .balign 16
dp06:
    .zero 50005 * 4
    .text
    .globl stoneGameIII
stoneGameIII:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    leaq dp06(%rip), %r13
    movslq %r12d, %rax
    movl $0, (%r13,%rax,4)
    movl %r12d, %ecx
    decl %ecx
.LstoneGameIIIl:
    testl %ecx, %ecx
    js .LstoneGameIIIfin
    movl $-2000000000, %r14d  # best
    xorl %r15d, %r15d  # 前缀和
    movl $1, %edx
.LstoneGameIIIk:
    cmpl $3, %edx
    jg .LstoneGameIIIkd
    leal (%rcx,%rdx,1), %eax
    cmpl %r12d, %eax
    jg .LstoneGameIIIkd
    leal (%rcx,%rdx,1), %eax
    decl %eax
    movslq %eax, %rax
    addl (%rbx,%rax,4), %r15d
    leal (%rcx,%rdx,1), %eax
    movslq %eax, %rax
    movl (%r13,%rax,4), %eax
    movl %r15d, %esi
    subl %eax, %esi
    cmpl %r14d, %esi
    jle .LstoneGameIIIkn
    movl %esi, %r14d
.LstoneGameIIIkn:
    incl %edx
    jmp .LstoneGameIIIk
.LstoneGameIIIkd:
    movslq %ecx, %rax
    movl %r14d, (%r13,%rax,4)
    decl %ecx
    jmp .LstoneGameIIIl
.LstoneGameIIIfin:
    movl (%r13), %eax
    testl %eax, %eax
    jg .LstoneGameIIIalice
    jl .LstoneGameIIIbob
    leaq sTie(%rip), %rax
    jmp .LstoneGameIIIret
.LstoneGameIIIalice:
    leaq sAlice(%rip), %rax
    jmp .LstoneGameIIIret
.LstoneGameIIIbob:
    leaq sBob(%rip), %rax
.LstoneGameIIIret:
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .rodata
sAlice:
    .ascii "Alice"
    .byte 0
sBob:
    .ascii "Bob"
    .byte 0
sTie:
    .ascii "Tie"
    .byte 0
    .section .note.GNU-stack,"",@progbits


# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1269. Number of Ways to Stay in the Same Place After Some Steps
    # int numWays(int steps, int arrLen)
    #
    # dp[p] = 走完当前步数后停在位置 p 的方案数；只需保留 0..min(arrLen-1, steps)。
    .bss
    .balign 16
dpa:
    .zero 512 * 4
dpb:
    .zero 512 * 4
    .text
    .globl numWays
numWays:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %edi, %r12d  # steps
    movl %esi, %r13d  # arrLen
    decl %r13d  # arrLen - 1
    cmpl %r12d, %r13d
    jle .LnumWaysok
    movl %r12d, %r13d  # maxP = min(arrLen-1, steps)
.LnumWaysok:
    leaq dpa(%rip), %r14
    leaq dpb(%rip), %r15
    movl %r13d, %ecx
    incl %ecx
    xorl %eax, %eax
    movq %r14, %rdi
    rep stosl
    movl $1, (%r14)  # dp[0] = 1
    movl $1000000007, %r8d
    xorl %ebx, %ebx  # 步数
.LnumWayssl:
    cmpl %r12d, %ebx
    jge .LnumWaysfin
    xorl %ecx, %ecx
.LnumWayspl:
    cmpl %r13d, %ecx
    jg .LnumWayspld
    movl (%r14,%rcx,4), %eax  # 原地
    testl %ecx, %ecx
    jz .LnumWaysnoleft
    addl -4(%r14,%rcx,4), %eax  # 从 p-1 走过来
    cmpl %r8d, %eax
    jl .LnumWaysnoleft
    subl %r8d, %eax
.LnumWaysnoleft:
    cmpl %r13d, %ecx
    jge .LnumWaysnoright
    addl 4(%r14,%rcx,4), %eax  # 从 p+1 走过来
    cmpl %r8d, %eax
    jl .LnumWaysnoright
    subl %r8d, %eax
.LnumWaysnoright:
    movl %eax, (%r15,%rcx,4)
    incl %ecx
    jmp .LnumWayspl
.LnumWayspld:
    # 交换
    movq %r14, %rax
    movq %r15, %r14
    movq %rax, %r15
    incl %ebx
    jmp .LnumWayssl
.LnumWaysfin:
    movl (%r14), %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


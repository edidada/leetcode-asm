# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 935. Knight Dialer
    # int knightDialer(int n)
    #
    # DP：a[d] 为当前长度下以数字 d 结尾的走法数，按下标转移表把 a 累加到 b 上，滚动 n-1 轮。
    .equ MOD, 1000000007
    .section .rodata
    .balign 4
nb:
    .long 4, 6, -1, -1
    .long 6, 8, -1, -1
    .long 7, 9, -1, -1
    .long 4, 8, -1, -1
    .long 0, 3, 9, -1
    .long -1, -1, -1, -1
    .long 0, 1, 7, -1
    .long 2, 6, -1, -1
    .long 1, 3, -1, -1
    .long 2, 4, -1, -1
    .bss
    .balign 4
a:
    .zero 12 * 4
b:
    .zero 12 * 4
    .text
    .globl knightDialer
knightDialer:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movl %edi, %r12d
    leaq a(%rip), %r13
    leaq b(%rip), %r14
    leaq nb(%rip), %r15
    xorl %ecx, %ecx
.LknightDialerinit:
    cmpl $10, %ecx
    jge .LknightDialerinitd
    movslq %ecx, %rax
    movl $1, (%r13,%rax,4)
    incl %ecx
    jmp .LknightDialerinit
.LknightDialerinitd:
    movl $1, %ebp
.LknightDialerstep:
    cmpl %r12d, %ebp
    jge .LknightDialersum
    xorl %ecx, %ecx
.LknightDialerz:
    cmpl $10, %ecx
    jge .LknightDialerzd
    movslq %ecx, %rax
    movl $0, (%r14,%rax,4)
    incl %ecx
    jmp .LknightDialerz
.LknightDialerzd:
    xorl %r8d, %r8d  # d
.LknightDialerd:
    cmpl $10, %r8d
    jge .LknightDialerdd
    movslq %r8d, %rax
    movl (%r13,%rax,4), %r9d  # 当前计数
    testl %r9d, %r9d
    jz .LknightDialerdn
    movl %r8d, %eax
    shll $4, %eax
    movslq %eax, %rax
    addq %r15, %rax
    xorl %r10d, %r10d  # 邻接槽
.LknightDialerslot:
    cmpl $4, %r10d
    jge .LknightDialerdn
    movslq %r10d, %rcx
    movl (%rax,%rcx,4), %edx
    testl %edx, %edx
    js .LknightDialerdn
    movslq %edx, %rcx
    movl (%r14,%rcx,4), %edi
    addl %r9d, %edi
    movl %edi, %r11d
    subl $1000000007, %r11d
    cmpl $0, %r11d
    jge .LknightDialerwrap
    movl %edi, %r11d
.LknightDialerwrap:
    movl %r11d, (%r14,%rcx,4)
    incl %r10d
    jmp .LknightDialerslot
.LknightDialerdn:
    incl %r8d
    jmp .LknightDialerd
.LknightDialerdd:
    xorl %ecx, %ecx
.LknightDialercp:
    cmpl $10, %ecx
    jge .LknightDialercpd
    movslq %ecx, %rax
    movl (%r14,%rax,4), %edx
    movl %edx, (%r13,%rax,4)
    incl %ecx
    jmp .LknightDialercp
.LknightDialercpd:
    incl %ebp
    jmp .LknightDialerstep
.LknightDialersum:
    xorq %r8, %r8
    xorl %ecx, %ecx
.LknightDialersl:
    cmpl $10, %ecx
    jge .LknightDialersld
    movslq %ecx, %rax
    movslq (%r13,%rax,4), %rdx
    addq %rdx, %r8
    incl %ecx
    jmp .LknightDialersl
.LknightDialersld:
    movq %r8, %rax
    xorl %edx, %edx
    movl $1000000007, %ecx
    divq %rcx
    movl %edx, %eax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1654. Minimum Jumps to Reach Home
    # int minimumJumps(int* forbidden, int forbiddenSize, int a, int b, int x)
    #
    # BFS，状态 = (位置, 上一步是否后退)。
    .bss
blk54:
    .zero 30005 * 1
vis54:
    .zero 30005*2 * 1
q54:
    .zero 30005*2 * 4
hd54:
    .zero 1 * 4
tl54:
    .zero 1 * 4
    .text
    .globl minimumJumps
minimumJumps:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    pushq %rbp
    subq $48, %rsp
    movq %rdi, %rbx  # forbidden
    movl %esi, %r12d  # n
    movl %edx, %r13d  # a
    movl %ecx, %r14d  # b
    movl %r8d, %r15d  # x
    # 清空
    leaq blk54(%rip), %r8
    leaq vis54(%rip), %r9
    xorl %ecx, %ecx
.LminimumJumpsz1:
    cmpl $30005, %ecx
    jge .LminimumJumpsz1d
    movslq %ecx, %rax
    movb $0, (%r8,%rax,1)
    movb $0, (%r9,%rax,1)
    incl %ecx
    jmp .LminimumJumpsz1
.LminimumJumpsz1d:
    # 上界 lim = max(x, 2000)，再取 forbidden 最大值，最后加 a+b
    movl %r15d, %ebp
    cmpl $2000, %ebp
    jge .LminimumJumpslb
    movl $2000, %ebp
.LminimumJumpslb:
    xorl %ecx, %ecx
.LminimumJumpsmf:
    cmpl %r12d, %ecx
    jge .LminimumJumpsmfd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %eax
    cmpl %ebp, %eax
    jle .LminimumJumpsmfn
    movl %eax, %ebp
.LminimumJumpsmfn:
    incl %ecx
    jmp .LminimumJumpsmf
.LminimumJumpsmfd:
    addl %r13d, %ebp
    addl %r14d, %ebp
    cmpl $29000, %ebp
    jle .LminimumJumpslc
    movl $29000, %ebp
.LminimumJumpslc:
    # 标记禁区
    xorl %ecx, %ecx
.LminimumJumpsmk:
    cmpl %r12d, %ecx
    jge .LminimumJumpsmkd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %eax
    cmpl %ebp, %eax
    jg .LminimumJumpsmkn
    cdqe 
    movb $1, (%r8,%rax,1)
.LminimumJumpsmkn:
    incl %ecx
    jmp .LminimumJumpsmk
.LminimumJumpsmkd:
    testl %r15d, %r15d
    jz .LminimumJumpszero
    cmpb $1, (%r8)
    je .LminimumJumpsno
    # 基址
    leaq q54(%rip), %r10
    movb $1, vis54(%rip)  # 状态 0（pos=0, dir=0）
    movl $0, hd54(%rip)
    movl $1, tl54(%rip)
    movl $0, (%r10)
    movl $0, (%rsp)  # 当前距离
    movl $1, 8(%rsp)  # 本层结束的队尾
.LminimumJumpsbfs:
    movl hd54(%rip), %eax
    cmpl tl54(%rip), %eax
    jge .LminimumJumpsno
    cmpl 8(%rsp), %eax
    jne .LminimumJumpsgo
    movl tl54(%rip), %eax
    movl %eax, 8(%rsp)
    incl (%rsp)
.LminimumJumpsgo:
    movl hd54(%rip), %eax
    cdqe 
    movl (%r10,%rax,4), %eax
    incl hd54(%rip)
    movl %eax, %edx
    andl $1, %edx  # dir
    shrl $1, %eax  # pos
    movl %eax, 16(%rsp)
    movl %edx, 24(%rsp)
    # 向前跳 a
    movl %eax, %ecx
    addl %r13d, %ecx
    cmpl %ebp, %ecx
    jg .LminimumJumpsback
    movslq %ecx, %rax
    cmpb $1, (%r8,%rax,1)
    je .LminimumJumpsback
    cmpb $1, (%r9,%rax,2)
    je .LminimumJumpsback
    cmpl %r15d, %ecx
    je .LminimumJumpsfound
    movb $1, (%r9,%rax,2)
    movl %ecx, %eax
    addl %eax, %eax
    movl tl54(%rip), %edx
    movslq %edx, %rdx
    movl %eax, (%r10,%rdx,4)
    incl tl54(%rip)
.LminimumJumpsback:
    cmpl $0, 24(%rsp)
    jne .LminimumJumpsnext
    movl 16(%rsp), %eax
    subl %r14d, %eax
    js .LminimumJumpsnext
    movslq %eax, %rax
    cmpb $1, (%r8,%rax,1)
    je .LminimumJumpsnext
    cmpb $1, 1(%r9,%rax,2)
    je .LminimumJumpsnext
    cmpl %r15d, %eax
    je .LminimumJumpsfound
    movb $1, 1(%r9,%rax,2)
    addl %eax, %eax
    incl %eax
    movl tl54(%rip), %edx
    movslq %edx, %rdx
    movl %eax, (%r10,%rdx,4)
    incl tl54(%rip)
.LminimumJumpsnext:
    jmp .LminimumJumpsbfs
.LminimumJumpsfound:
    movl (%rsp), %eax
    incl %eax
    jmp .LminimumJumpsret
.LminimumJumpszero:
    xorl %eax, %eax
    jmp .LminimumJumpsret
.LminimumJumpsno:
    movl $-1, %eax
.LminimumJumpsret:
    addq $48, %rsp
    popq %rbp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


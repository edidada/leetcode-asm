# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1463. Cherry Pickup II
    # int cherryPickup(int** grid, int gridSize, int* gridColSize)
    #
    # dp[c1][c2] 表示当前行两个机器人分别位于 c1、c2 时的最大收益，逐行滚动。
    .bss
cur63:
    .zero 4905 * 4
nxt63:
    .zero 4905 * 4
    .text
    .globl cherryPickup
cherryPickup:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $16, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movl (%rdx), %r13d
    leaq cur63(%rip), %r14
    leaq nxt63(%rip), %r15
    movl %r13d, %r11d
    imull %r13d, %r11d
    movl %r11d, (%rsp)  # 单元数
    movl $4293967296, %eax  # -1000000
    xorl %ecx, %ecx
.LcherryPickupzi:
    cmpl %r11d, %ecx
    jge .LcherryPickupzid
    movslq %ecx, %rdx
    movl %eax, (%r14,%rdx,4)
    incl %ecx
    jmp .LcherryPickupzi
.LcherryPickupzid:
    movq (%rbx), %rax
    movl (%rax), %ecx
    movl %r13d, %edx
    decl %edx
    movslq %edx, %rdx
    movl (%rax,%rdx,4), %esi
    addl %esi, %ecx
    cmpl $1, %r13d
    jne .LcherryPickupk1
    movq (%rbx), %rax
    subl (%rax), %ecx
.LcherryPickupk1:
    movl %r13d, %eax
    decl %eax
    movslq %eax, %rax
    movl %ecx, (%r14,%rax,4)
    movl $1, %r10d
.LcherryPickuprl:
    cmpl %r12d, %r10d
    jge .LcherryPickuprld
    movl (%rsp), %r11d
    movl $4293967296, %eax
    xorl %ecx, %ecx
.LcherryPickupzn:
    cmpl %r11d, %ecx
    jge .LcherryPickupznd
    movslq %ecx, %rdx
    movl %eax, (%r15,%rdx,4)
    incl %ecx
    jmp .LcherryPickupzn
.LcherryPickupznd:
    xorl %ecx, %ecx  # c1
.LcherryPickupc1:
    cmpl %r13d, %ecx
    jge .LcherryPickupc1d
    xorl %edx, %edx  # c2
.LcherryPickupc2:
    cmpl %r13d, %edx
    jge .LcherryPickupc2d
    movl $4293967296, %esi  # best
    movl $-1, %edi
.LcherryPickupd1:
    cmpl $1, %edi
    jg .LcherryPickupd1d
    movl %ecx, %ebp
    addl %edi, %ebp  # nc1
    testl %ebp, %ebp
    js .LcherryPickupd1n
    cmpl %r13d, %ebp
    jge .LcherryPickupd1n
    movl $-1, %r8d
.LcherryPickupd2:
    cmpl $1, %r8d
    jg .LcherryPickupd2d
    movl %edx, %r9d
    addl %r8d, %r9d  # nc2
    testl %r9d, %r9d
    js .LcherryPickupd2n
    cmpl %r13d, %r9d
    jge .LcherryPickupd2n
    movl %ebp, %eax
    imull %r13d, %eax
    addl %r9d, %eax
    movslq %eax, %rax
    movl (%r14,%rax,4), %eax
    cmpl %esi, %eax
    jle .LcherryPickupd2n
    movl %eax, %esi
.LcherryPickupd2n:
    incl %r8d
    jmp .LcherryPickupd2
.LcherryPickupd2d:
    incl %edi
    jmp .LcherryPickupd1
.LcherryPickupd1n:
    incl %edi
    jmp .LcherryPickupd1
.LcherryPickupd1d:
    cmpl $4293967296, %esi
    je .LcherryPickupc2n  # 不可达
    movslq %r10d, %rax
    movq (%rbx,%rax,8), %rax
    movslq %ecx, %rdi
    movl (%rax,%rdi,4), %r8d  # grid[r][c1]
    cmpl %edx, %ecx
    je .LcherryPickupg1
    movslq %edx, %rdi
    addl (%rax,%rdi,4), %r8d  # grid[r][c2]
.LcherryPickupg1:
    addl %r8d, %esi
    movl %ecx, %eax
    imull %r13d, %eax
    addl %edx, %eax
    movslq %eax, %rax
    movl %esi, (%r15,%rax,4)
.LcherryPickupc2n:
    incl %edx
    jmp .LcherryPickupc2
.LcherryPickupc2d:
    incl %ecx
    jmp .LcherryPickupc1
.LcherryPickupc1d:
    movq %r14, %rax
    movq %r15, %r14
    movq %rax, %r15
    incl %r10d
    jmp .LcherryPickuprl
.LcherryPickuprld:
    movl $4293967296, %esi
    movl (%rsp), %ecx
    xorl %edx, %edx
.LcherryPickupfl:
    cmpl %ecx, %edx
    jge .LcherryPickupfld
    movslq %edx, %rax
    movl (%r14,%rax,4), %eax
    cmpl %esi, %eax
    jle .LcherryPickupfln
    movl %eax, %esi
.LcherryPickupfln:
    incl %edx
    jmp .LcherryPickupfl
.LcherryPickupfld:
    movl %esi, %eax
    addq $16, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits


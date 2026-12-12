# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 996. Number of Squareful Arrays
    # int numSquarefulPerms(int* nums, int numsSize)
    #
    # 排序 + 回溯。先预处理任意两个下标之和是否为完全平方数，
    # 回溯时同层跳过重复数字，避免重复计数。
    .bss
    .balign 4
arr:
    .zero 16 * 4
used:
    .zero 16 * 1
adj:
    .zero 256 * 1
res:
    .zero 1 * 4
gN:
    .zero 1 * 4
    .text
    .globl numSquarefulPerms
numSquarefulPerms:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movl %esi, gN(%rip)
    xorl %ecx, %ecx
.LnumSquarefulPermscp:
    cmpl %r12d, %ecx
    jge .LnumSquarefulPermscpd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %eax
    leaq arr(%rip), %rdx
    movslq %ecx, %r8
    movl %eax, (%rdx,%r8,4)
    incl %ecx
    jmp .LnumSquarefulPermscp
.LnumSquarefulPermscpd:
    movl $1, %ecx
.LnumSquarefulPermsoi:
    cmpl %r12d, %ecx
    jge .LnumSquarefulPermsoid
    leaq arr(%rip), %rdx
    movslq %ecx, %r8
    movl (%rdx,%r8,4), %eax
    movl %ecx, %r8d
.LnumSquarefulPermsins:
    testl %r8d, %r8d
    jle .LnumSquarefulPermsinsd
    movslq %r8d, %r9
    movl -4(%rdx,%r9,4), %r10d
    cmpl %eax, %r10d
    jle .LnumSquarefulPermsinsd
    movl %r10d, (%rdx,%r9,4)
    decl %r8d
    jmp .LnumSquarefulPermsins
.LnumSquarefulPermsinsd:
    movslq %r8d, %r9
    movl %eax, (%rdx,%r9,4)
    incl %ecx
    jmp .LnumSquarefulPermsoi
.LnumSquarefulPermsoid:
    xorl %r13d, %r13d
.LnumSquarefulPermsai:
    cmpl %r12d, %r13d
    jge .LnumSquarefulPermsaid
    xorl %r14d, %r14d
.LnumSquarefulPermsaj:
    cmpl %r12d, %r14d
    jge .LnumSquarefulPermsajd
    leaq arr(%rip), %rdx
    movslq %r13d, %rax
    movl (%rdx,%rax,4), %edi
    movslq %r14d, %rax
    addl (%rdx,%rax,4), %edi
    call issq
    leaq adj(%rip), %rdx
    movl %r13d, %ecx
    imull %r12d, %ecx
    addl %r14d, %ecx
    movslq %ecx, %rcx
    movb %al, (%rdx,%rcx,1)
    incl %r14d
    jmp .LnumSquarefulPermsaj
.LnumSquarefulPermsajd:
    incl %r13d
    jmp .LnumSquarefulPermsai
.LnumSquarefulPermsaid:
    movl $0, res(%rip)
    leaq used(%rip), %rdi
    xorl %eax, %eax
    movl $16, %ecx
    rep stosb
    movl $-1, %edi
    xorl %esi, %esi
    call dfs
    movl res(%rip), %eax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    # issq(edi=v) -> eax 0/1
issq:
    xorl %eax, %eax
    xorl %ecx, %ecx
.LnumSquarefulPermsl:
    movl %ecx, %edx
    imull %ecx, %edx
    cmpl %edi, %edx
    jg .LnumSquarefulPermsno
    je .LnumSquarefulPermsyes
    incl %ecx
    jmp .LnumSquarefulPermsl
.LnumSquarefulPermsyes:
    movl $1, %eax
.LnumSquarefulPermsno:
    ret
    # dfs(edi=prevIdx, esi=depth)
dfs:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movl %edi, %ebx
    movl %esi, %ebp
    movl gN(%rip), %eax
    cmpl %eax, %ebp
    jne .LnumSquarefulPermsgo
    incl res(%rip)
    jmp .LnumSquarefulPermsout
.LnumSquarefulPermsgo:
    xorl %r12d, %r12d
.LnumSquarefulPermsloop:
    cmpl gN(%rip), %r12d
    jge .LnumSquarefulPermsout
    leaq used(%rip), %rax
    movslq %r12d, %rcx
    cmpb $0, (%rax,%rcx,1)
    jne .LnumSquarefulPermsnext
    testl %r12d, %r12d
    jz .LnumSquarefulPermsnodup
    leaq arr(%rip), %rax
    movl (%rax,%rcx,4), %edx
    movslq %r12d, %r8
    movl -4(%rax,%r8,4), %edi
    cmpl %edi, %edx
    jne .LnumSquarefulPermsnodup
    leaq used(%rip), %rax
    movzbl -1(%rax,%r8,1), %edi
    testl %edi, %edi
    jz .LnumSquarefulPermsnext
.LnumSquarefulPermsnodup:
    testl %ebp, %ebp
    jz .LnumSquarefulPermstake
    movl %ebx, %eax
    imull gN(%rip), %eax
    addl %r12d, %eax
    leaq adj(%rip), %rcx
    movslq %eax, %rax
    cmpb $0, (%rcx,%rax,1)
    je .LnumSquarefulPermsnext
.LnumSquarefulPermstake:
    leaq used(%rip), %rax
    movslq %r12d, %rcx
    movb $1, (%rax,%rcx,1)
    movl %r12d, %edi
    movl %ebp, %esi
    incl %esi
    call dfs
    leaq used(%rip), %rax
    movslq %r12d, %rcx
    movb $0, (%rax,%rcx,1)
.LnumSquarefulPermsnext:
    incl %r12d
    jmp .LnumSquarefulPermsloop
.LnumSquarefulPermsout:
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


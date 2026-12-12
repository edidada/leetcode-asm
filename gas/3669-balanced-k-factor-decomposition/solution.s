# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3669. Balanced K-Factor Decomposition
    # int* minDifference(int n, int k, int* returnSize)
    #
    .bss
    .balign 4
dv7:
    .zero 130 * 4
dn7:
    .zero 4 * 4
kk7:
    .zero 4 * 4
cs7:
    .zero 8 * 4
bs7:
    .zero 8 * 4
bd7:
    .zero 4 * 4
    .text
    .globl minDifference
minDifference:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $32, %rsp
    movl %edi, %r12d
    movl %esi, kk7(%rip)
    movq %rdx, (%rsp)
    leaq dv7(%rip), %rbx
    xorl %r13d, %r13d
    movl $1, %ecx
.LminDifferencedl:
    cmpl %r12d, %ecx
    jg .LminDifferencedld
    movl %r12d, %eax
    xorl %edx, %edx
    divl %ecx
    testl %edx, %edx
    jnz .LminDifferencedn
    movslq %r13d, %rdx
    movl %ecx, (%rbx,%rdx,4)
    incl %r13d
.LminDifferencedn:
    incl %ecx
    jmp .LminDifferencedl
.LminDifferencedld:
    movl %r13d, dn7(%rip)
    movl $2147483647, bd7(%rip)
    movl %r12d, %edi
    xorl %esi, %esi
    xorl %edx, %edx
    movl $2147483647, %ecx
    xorl %r8d, %r8d
    call kdfs
    movq (%rsp), %rdx
    movl kk7(%rip), %eax
    movl %eax, (%rdx)
    leaq bs7(%rip), %rax
    addq $32, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    # ---- 内部递归：edi=剩余积 esi=已选个数 edx=起始约数下标 ecx=当前最小 r8d=当前最大 ----
kdfs:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %edi, %r12d
    movl %esi, %r13d
    movl %edx, %r14d
    movl %ecx, %r15d
    movl %r8d, %ebx
    movl kk7(%rip), %eax
    decl %eax
    cmpl %eax, %r13d
    jl .Lkdfsmore
    leaq dv7(%rip), %rax
    movslq %r14d, %rdx
    cmpl (%rax,%rdx,4), %r12d
    jl .Lkdfsdone
    leaq cs7(%rip), %rax
    movslq %r13d, %rdx
    movl %r12d, (%rax,%rdx,4)
    movl %r12d, %eax
    cmpl %r15d, %eax
    jge .Lkdfsn1
    movl %eax, %r15d
.Lkdfsn1:
    cmpl %ebx, %eax
    jle .Lkdfsn2
    movl %eax, %ebx
.Lkdfsn2:
    movl %ebx, %edx
    subl %r15d, %edx
    cmpl bd7(%rip), %edx
    jge .Lkdfsdone
    movl %edx, bd7(%rip)
    leaq cs7(%rip), %rsi
    leaq bs7(%rip), %rdi
    xorl %ecx, %ecx
.Lkdfscp:
    cmpl kk7(%rip), %ecx
    jge .Lkdfsdone
    movl (%rsi,%rcx,4), %eax
    movl %eax, (%rdi,%rcx,4)
    incl %ecx
    jmp .Lkdfscp
.Lkdfsmore:
    movl %r14d, %ebp
.Lkdfsjl:
    cmpl dn7(%rip), %ebp
    jge .Lkdfsdone
    leaq dv7(%rip), %rax
    movslq %ebp, %rdx
    movl (%rax,%rdx,4), %esi
    movl %r12d, %eax
    xorl %edx, %edx
    divl %esi
    testl %edx, %edx
    jnz .Lkdfsjn
    leaq cs7(%rip), %r9
    movslq %r13d, %rdx
    movl %esi, (%r9,%rdx,4)
    movl %r15d, %ecx
    cmpl %ecx, %esi
    jge .Lkdfsm1
    movl %esi, %ecx
.Lkdfsm1:
    movl %ebx, %r8d
    cmpl %r8d, %esi
    jle .Lkdfsm2
    movl %esi, %r8d
.Lkdfsm2:
    movl %eax, %edi
    movl %r13d, %esi
    incl %esi
    movl %ebp, %edx
    call kdfs
.Lkdfsjn:
    incl %ebp
    jmp .Lkdfsjl
.Lkdfsdone:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


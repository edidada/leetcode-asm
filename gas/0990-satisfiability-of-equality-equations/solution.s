# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 990. Satisfiability of Equality Equations
    # bool equationsPossible(char** equations, int equationsSize)
    #
    # 并查集：先合并所有 == 的字母，再检查每个 != 是否落在同一集合。
    .bss
    .balign 4
par:
    .zero 26 * 1
    .text
    .globl equationsPossible
equationsPossible:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    leaq par(%rip), %rdi
    xorl %ecx, %ecx
.LequationsPossibleinit:
    cmpl $26, %ecx
    jge .LequationsPossibleinitd
    movb %cl, (%rdi,%rcx,1)
    incl %ecx
    jmp .LequationsPossibleinit
.LequationsPossibleinitd:
    xorl %r13d, %r13d
.LequationsPossiblep1:
    cmpl %r12d, %r13d
    jge .LequationsPossiblep1d
    movslq %r13d, %rax
    movq (%rbx,%rax,8), %r14
    cmpb $61, 1(%r14)
    jne .LequationsPossiblep1n
    movzbl (%r14), %edi
    subl $97, %edi
    movzbl 3(%r14), %esi
    subl $97, %esi
    call unite
.LequationsPossiblep1n:
    incl %r13d
    jmp .LequationsPossiblep1
.LequationsPossiblep1d:
    xorl %r13d, %r13d
.LequationsPossiblep2:
    cmpl %r12d, %r13d
    jge .LequationsPossiblep2d
    movslq %r13d, %rax
    movq (%rbx,%rax,8), %r14
    cmpb $33, 1(%r14)
    jne .LequationsPossiblep2n
    movzbl (%r14), %edi
    subl $97, %edi
    call root
    movl %eax, %r15d
    movzbl 3(%r14), %edi
    subl $97, %edi
    call root
    cmpl %r15d, %eax
    jne .LequationsPossiblep2n
    xorl %eax, %eax
    jmp .LequationsPossibleout
.LequationsPossiblep2n:
    incl %r13d
    jmp .LequationsPossiblep2
.LequationsPossiblep2d:
    movl $1, %eax
.LequationsPossibleout:
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    # unite(edi, esi)
unite:
    pushq %rbx
    pushq %rbp
    subq $8, %rsp
    movl %esi, %ebp
    call root
    movl %eax, %ebx
    movl %ebp, %edi
    call root
    leaq par(%rip), %rcx
    movslq %ebx, %rdx
    movb %al, (%rcx,%rdx,1)
    addq $8, %rsp
    popq %rbp
    popq %rbx
    ret
    # root(edi) -> eax
root:
    leaq par(%rip), %rcx
    movslq %edi, %rax
    movzbl (%rcx,%rax,1), %eax
.LequationsPossiblerl:
    movslq %eax, %rdx
    movzbl (%rcx,%rdx,1), %r8d
    cmpl %eax, %r8d
    je .LequationsPossiblerd
    movl %r8d, %eax
    jmp .LequationsPossiblerl
.LequationsPossiblerd:
    ret
    .section .note.GNU-stack,"",@progbits


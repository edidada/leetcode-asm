# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3742. Maximum Path Score in a Grid
    # int maxPathScore(int** grid, int gridSize, int* gridColSize, int k)
    #
    .bss
    .balign 4
bufA:
    .zero 200600 * 4
bufB:
    .zero 200600 * 4
    .text
    .globl maxPathScore
maxPathScore:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $96, %rsp
    movq %rdi, (%rsp)
    movq %rdx, 8(%rsp)
    movl %esi, %r12d
    movl (%rdx), %eax
    movl %eax, %r13d
    movl %ecx, %r14d
    incl %r14d
    movl %r13d, %eax
    imull %r14d, %eax
    movl %eax, %r15d
    leaq bufA(%rip), %rdi
    movl %r15d, %ecx
    movl $-1, %eax
    rep stosl
    leaq bufB(%rip), %rdi
    movl %r15d, %ecx
    movl $-1, %eax
    rep stosl
    leaq bufB(%rip), %rax
    movq %rax, 56(%rsp)
    leaq bufA(%rip), %rax
    movq %rax, 64(%rsp)
    xorl %ebx, %ebx
.LmaxPathScorerow:
    cmpl %r12d, %ebx
    jge .LmaxPathScorerowd
    movq 56(%rsp), %r8
    movq 64(%rsp), %r9
    movslq %ebx, %rax
    movq (%rsp), %rsi
    movq (%rsi,%rax,8), %rsi
    xorl %ebp, %ebp
.LmaxPathScorecol:
    cmpl %r13d, %ebp
    jge .LmaxPathScorecold
    movslq %ebp, %rax
    movl (%rsi,%rax,4), %eax
    xorl %r10d, %r10d
    testl %eax, %eax
    jz .LmaxPathScorezc
    movl $1, %r10d
.LmaxPathScorezc:
    movl %eax, %r11d
    movslq %ebp, %rax
    imulq %r14, %rax
    leaq (%r8,%rax,4), %rdi
    movq %rdi, 32(%rsp)
    testl %ebx, %ebx
    jnz .LmaxPathScorenorm
    testl %ebp, %ebp
    jnz .LmaxPathScorenorm
    movl $0, (%rdi)
    movl $1, %ecx
.LmaxPathScorefn:
    cmpl %r14d, %ecx
    jge .LmaxPathScorenext
    movslq %ecx, %rdx
    movl $-1, (%rdi,%rdx,4)
    incl %ecx
    jmp .LmaxPathScorefn
.LmaxPathScorenorm:
    movslq %ebp, %rax
    imulq %r14, %rax
    leaq (%r9,%rax,4), %rdx
    movq %rdx, 40(%rsp)
    movl %r14d, %eax
    shll $2, %eax
    cdqe 
    movq %rdi, %rcx
    subq %rax, %rcx
    movq %rcx, 48(%rsp)
    xorl %eax, %eax
.LmaxPathScorec2:
    cmpl %r14d, %eax
    jge .LmaxPathScorenext
    cmpl %r10d, %eax
    jl .LmaxPathScoresneg
    movl %eax, %edx
    subl %r10d, %edx
    movslq %edx, %rdx
    movq $-1, %rdi
    testl %ebx, %ebx
    jz .LmaxPathScorenoup
    movq 40(%rsp), %rcx
    movslq (%rcx,%rdx,4), %rcx
    testl %ecx, %ecx
    jl .LmaxPathScorenoup
    movq %rcx, %rdi
.LmaxPathScorenoup:
    testl %ebp, %ebp
    jz .LmaxPathScorenoleft
    movq 48(%rsp), %rcx
    movslq (%rcx,%rdx,4), %rcx
    testl %ecx, %ecx
    jl .LmaxPathScorenoleft
    cmpq %rdi, %rcx
    jle .LmaxPathScorenoleft
    movq %rcx, %rdi
.LmaxPathScorenoleft:
    testl %edi, %edi
    jl .LmaxPathScoresneg
    addl %r11d, %edi
    movq 32(%rsp), %rcx
    movslq %eax, %rdx
    movl %edi, (%rcx,%rdx,4)
    incl %eax
    jmp .LmaxPathScorec2
.LmaxPathScoresneg:
    movq 32(%rsp), %rcx
    movslq %eax, %rdx
    movl $-1, (%rcx,%rdx,4)
    incl %eax
    jmp .LmaxPathScorec2
.LmaxPathScorenext:
    incl %ebp
    jmp .LmaxPathScorecol
.LmaxPathScorecold:
    movq 56(%rsp), %rax
    movq 64(%rsp), %rdx
    movq %rdx, 56(%rsp)
    movq %rax, 64(%rsp)
    incl %ebx
    jmp .LmaxPathScorerow
.LmaxPathScorerowd:
    movq 64(%rsp), %r8
    movl %r13d, %eax
    decl %eax
    movslq %eax, %rax
    imulq %r14, %rax
    leaq (%r8,%rax,4), %rdi
    movl $-1, %ebx
    xorl %ecx, %ecx
.LmaxPathScoreres:
    cmpl %r14d, %ecx
    jge .LmaxPathScoreresd
    movslq %ecx, %rdx
    movl (%rdi,%rdx,4), %eax
    cmpl %ebx, %eax
    jle .LmaxPathScorern
    movl %eax, %ebx
.LmaxPathScorern:
    incl %ecx
    jmp .LmaxPathScoreres
.LmaxPathScoreresd:
    movl %ebx, %eax
    addq $96, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


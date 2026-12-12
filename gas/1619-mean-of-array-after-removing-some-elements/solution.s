# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1619. Mean of Array After Removing Some Elements
    # double trimMean(int* arr, int arrSize)
    .text
cmp19:
    movl (%rdi), %eax
    movl (%rsi), %edx
    cmpl %edx, %eax
    jl .Lcmp19lt
    jg .Lcmp19gt
    xorl %eax, %eax
    ret
.Lcmp19lt:
    movl $-1, %eax
    ret
.Lcmp19gt:
    movl $1, %eax
    ret
    .globl trimMean
trimMean:
    pushq %rbx
    pushq %r12
    pushq %r13
    subq $16, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movq %rbx, %rdi
    movslq %r12d, %rsi
    movl $4, %edx
    leaq cmp19(%rip), %rcx
    call qsort@PLT
    movl %r12d, %eax
    xorl %edx, %edx
    movl $20, %ecx
    divl %ecx
    movl %eax, %r13d  # k
    # 求和
    xorl %r8d, %r8d
    movl %r13d, %ecx
.LtrimMeanl:
    movl %r12d, %eax
    subl %r13d, %eax
    cmpl %eax, %ecx
    jge .LtrimMeand
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %eax
    addl %eax, %r8d
    incl %ecx
    jmp .LtrimMeanl
.LtrimMeand:
    movl %r8d, %eax
    cvtsi2sdl %eax, %xmm0
    movl %r12d, %eax
    movl %r13d, %ecx
    addl %ecx, %ecx
    subl %ecx, %eax
    cvtsi2sdl %eax, %xmm1
    divsd %xmm1, %xmm0
    addq $16, %rsp
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


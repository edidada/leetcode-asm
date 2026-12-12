# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1637. Widest Vertical Area Between Two Points Containing No Points
    # int maxWidthOfVerticalArea(int** points, int pointsSize, int* pointsColSize)
    .bss
xs37:
    .zero 100005 * 4
    .text
cmp37:
    movl (%rdi), %eax
    movl (%rsi), %edx
    cmpl %edx, %eax
    jl .Lcmp37lt
    jg .Lcmp37gt
    xorl %eax, %eax
    ret
.Lcmp37lt:
    movl $-1, %eax
    ret
.Lcmp37gt:
    movl $1, %eax
    ret
    .globl maxWidthOfVerticalArea
maxWidthOfVerticalArea:
    pushq %rbx
    pushq %r12
    pushq %r13
    subq $16, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    leaq xs37(%rip), %r13
    xorl %ecx, %ecx
.LmaxWidthOfVerticalAreacp:
    cmpl %r12d, %ecx
    jge .LmaxWidthOfVerticalAreacpd
    movslq %ecx, %rax
    movq (%rbx,%rax,8), %rdx
    movl (%rdx), %eax
    movslq %ecx, %rdx
    movl %eax, (%r13,%rdx,4)
    incl %ecx
    jmp .LmaxWidthOfVerticalAreacp
.LmaxWidthOfVerticalAreacpd:
    movq %r13, %rdi
    movslq %r12d, %rsi
    movl $4, %edx
    leaq cmp37(%rip), %rcx
    call qsort@PLT
    xorl %r8d, %r8d  # 最大间隔
    movl $1, %ecx
.LmaxWidthOfVerticalAreal:
    cmpl %r12d, %ecx
    jge .LmaxWidthOfVerticalAread
    movslq %ecx, %rax
    movl (%r13,%rax,4), %eax
    movl %ecx, %edx
    decl %edx
    movslq %edx, %rdx
    subl (%r13,%rdx,4), %eax
    cmpl %r8d, %eax
    jle .LmaxWidthOfVerticalArean
    movl %eax, %r8d
.LmaxWidthOfVerticalArean:
    incl %ecx
    jmp .LmaxWidthOfVerticalAreal
.LmaxWidthOfVerticalAread:
    movl %r8d, %eax
    addq $16, %rsp
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


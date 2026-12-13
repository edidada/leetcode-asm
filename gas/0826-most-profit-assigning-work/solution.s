# LeetCode 826. Most Profit Assigning Work
# int maxProfitAssignment(int *difficulty, int difficultySize, int *profit, int profitSize,
#                         int *worker, int workerSize)
# GAS (AT&T syntax) / System V AMD64 ABI

    .bss
    .align 16
best826:
    .zero 100008*4

    .text
    .globl  maxProfitAssignment
    .type   maxProfitAssignment, @function
maxProfitAssignment:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movq    %rdx, %r13
    movq    %r8, %r14
    movl    %r9d, %r15d
    movl    %esi, %ebp
    leaq    best826(%rip), %rbx
    movq    %rbx, %rdi
    movl    $100008, %ecx
    xorl    %eax, %eax
    rep     stosl
    xorl    %ecx, %ecx
.Lmp_f:
    cmpl    %ebp, %ecx
    jge     .Lmp_fd
    movl    (%r12,%rcx,4), %eax
    movl    (%r13,%rcx,4), %edx
    cmpl    (%rbx,%rax,4), %edx
    jle     .Lmp_fn
    movl    %edx, (%rbx,%rax,4)
.Lmp_fn:
    incl    %ecx
    jmp     .Lmp_f
.Lmp_fd:
    xorl    %ecx, %ecx
    xorl    %edx, %edx
.Lmp_p:
    cmpl    $100008, %ecx
    jge     .Lmp_pd
    movl    (%rbx,%rcx,4), %eax
    cmpl    %edx, %eax
    jle     .Lmp_ps
    movl    %eax, %edx
.Lmp_ps:
    movl    %edx, (%rbx,%rcx,4)
    incl    %ecx
    jmp     .Lmp_p
.Lmp_pd:
    xorl    %r10d, %r10d
    xorl    %ecx, %ecx
.Lmp_s:
    cmpl    %r15d, %ecx
    jge     .Lmp_sd
    movl    (%r14,%rcx,4), %eax
    addl    (%rbx,%rax,4), %r10d
    incl    %ecx
    jmp     .Lmp_s
.Lmp_sd:
    movl    %r10d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   maxProfitAssignment, .-maxProfitAssignment

    .section .note.GNU-stack,"",@progbits

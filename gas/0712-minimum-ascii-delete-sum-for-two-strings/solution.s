# LeetCode 712. Minimum ASCII Delete Sum for Two Strings
# int minimumDeleteSum(char *s1, char *s2)
# GAS (AT&T syntax) / System V AMD64 ABI

    .bss
    .align 16
dp712:
    .zero 1001*1001*4

    .text
    .globl  minimumDeleteSum
    .type   minimumDeleteSum, @function
minimumDeleteSum:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movq    %rsi, %r13
    xorl    %ebx, %ebx
.Lmd_l1:
    cmpb    $0, (%r12,%rbx)
    je      .Lmd_l1d
    incl    %ebx
    jmp     .Lmd_l1
.Lmd_l1d:
    xorl    %ebp, %ebp
.Lmd_l2:
    cmpb    $0, (%r13,%rbp)
    je      .Lmd_l2d
    incl    %ebp
    jmp     .Lmd_l2
.Lmd_l2d:
    leaq    dp712(%rip), %r15
    movl    $0, (%r15)
    xorl    %ecx, %ecx
    movl    $1, %edx
.Lmd_r0:
    cmpl    %ebp, %edx
    jg      .Lmd_r0d
    movzbl  -1(%r13,%rdx), %eax
    addl    %eax, %ecx
    movl    %ecx, (%r15,%rdx,4)
    incl    %edx
    jmp     .Lmd_r0
.Lmd_r0d:
    xorl    %ecx, %ecx
    movl    $1, %edx
.Lmd_c0:
    cmpl    %ebx, %edx
    jg      .Lmd_c0d
    movzbl  -1(%r12,%rdx), %eax
    addl    %eax, %ecx
    movl    %edx, %eax
    imull   $4004, %eax, %eax
    movl    %ecx, (%r15,%rax)
    incl    %edx
    jmp     .Lmd_c0
.Lmd_c0d:
    movl    $1, %r14d
.Lmd_mi:
    cmpl    %ebx, %r14d
    jg      .Lmd_mid
    movl    $1, %r8d
.Lmd_mj:
    cmpl    %ebp, %r8d
    jg      .Lmd_mjd
    movzbl  -1(%r12,%r14), %r9d
    movzbl  -1(%r13,%r8), %r10d
    movl    %r14d, %eax
    imull   $4004, %eax, %eax
    leaq    (%r15,%rax), %r11
    leaq    -4004(%r11), %rdx
    cmpl    %r10d, %r9d
    jne     .Lmd_ne
    movl    -4(%rdx,%r8,4), %eax
    movl    %eax, (%r11,%r8,4)
    jmp     .Lmd_nxt
.Lmd_ne:
    movl    (%rdx,%r8,4), %eax
    addl    %r9d, %eax
    movl    -4(%r11,%r8,4), %ecx
    addl    %r10d, %ecx
    cmpl    %ecx, %eax
    jle     .Lmd_st
    movl    %ecx, %eax
.Lmd_st:
    movl    %eax, (%r11,%r8,4)
.Lmd_nxt:
    incl    %r8d
    jmp     .Lmd_mj
.Lmd_mjd:
    incl    %r14d
    jmp     .Lmd_mi
.Lmd_mid:
    movl    %ebx, %eax
    imull   $4004, %eax, %eax
    leal    (%rax,%rbp,4), %eax
    movl    (%r15,%rax), %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   minimumDeleteSum, .-minimumDeleteSum

    .section .note.GNU-stack,"",@progbits

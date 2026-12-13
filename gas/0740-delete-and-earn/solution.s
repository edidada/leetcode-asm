# LeetCode 740. Delete and Earn
# int deleteAndEarn(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI

    .bss
    .align 16
cnt740:
    .zero 10001*4

    .text
    .globl  deleteAndEarn
    .type   deleteAndEarn, @function
deleteAndEarn:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    movq    %rdi, %r12
    movl    %esi, %r13d
    xorl    %eax, %eax
    xorl    %ecx, %ecx
.Lde_m:
    cmpl    %r13d, %ecx
    jge     .Lde_md
    movl    (%r12,%rcx,4), %edx
    cmpl    %eax, %edx
    jle     .Lde_n
    movl    %edx, %eax
.Lde_n:
    incl    %ecx
    jmp     .Lde_m
.Lde_md:
    movl    %eax, %ebp
    leaq    cnt740(%rip), %r8
    xorl    %ecx, %ecx
.Lde_z:
    cmpl    $10001, %ecx
    jge     .Lde_zd
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lde_z
.Lde_zd:
    xorl    %ecx, %ecx
.Lde_c:
    cmpl    %r13d, %ecx
    jge     .Lde_cd
    movl    (%r12,%rcx,4), %edx
    incl    (%r8,%rdx,4)
    incl    %ecx
    jmp     .Lde_c
.Lde_cd:
    xorq    %r9, %r9
    xorq    %r10, %r10
    movl    $1, %ecx
.Lde_dp:
    cmpl    %ebp, %ecx
    jg      .Lde_dpd
    movl    (%r8,%rcx,4), %edx
    imulq   %rcx, %rdx
    leaq    (%r10,%rdx), %r11
    cmpq    %r9, %r10
    jge     .Lde_s1
    movq    %r9, %r10
.Lde_s1:
    movq    %r11, %r9
    incl    %ecx
    jmp     .Lde_dp
.Lde_dpd:
    movq    %r9, %rax
    cmpq    %rax, %r10
    jle     .Lde_r
    movq    %r10, %rax
.Lde_r:
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   deleteAndEarn, .-deleteAndEarn

    .section .note.GNU-stack,"",@progbits


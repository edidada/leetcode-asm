# LeetCode 801. Minimum Swaps To Make Sequences Increasing
# int minSwap(int *nums1, int nums1Size, int *nums2, int nums2Size)
# GAS (AT&T syntax) / System V AMD64 ABI

    .text
    .globl  minSwap
    .type   minSwap, @function
minSwap:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movq    %rdx, %r13
    movl    %ecx, %ebp
    cmpl    $1, %ebp
    jg      .Lms_go
    xorl    %eax, %eax
    jmp     .Lms_ret
.Lms_go:
    movl    $0, %r14d
    movl    $1, %r15d
    movl    $1, %ebx
.Lms_loop:
    cmpl    %ebp, %ebx
    jge     .Lms_done
    movslq  %ebx, %rax
    movl    (%r12,%rax,4), %r10d
    movl    (%r13,%rax,4), %r11d
    movl    -4(%r12,%rax,4), %esi
    movl    -4(%r13,%rax,4), %edi
    movl    $0x3fffffff, %r8d
    movl    %r8d, %r9d
    cmpl    %r10d, %esi
    jge     .Lms_c2
    cmpl    %r11d, %edi
    jge     .Lms_c2
    cmpl    %r8d, %r14d
    jge     .Lms_c1b
    movl    %r14d, %r8d
.Lms_c1b:
    leal    1(%r15), %eax
    cmpl    %r9d, %eax
    jge     .Lms_c2
    movl    %eax, %r9d
.Lms_c2:
    cmpl    %r11d, %esi
    jge     .Lms_c3
    cmpl    %r10d, %edi
    jge     .Lms_c3
    cmpl    %r8d, %r15d
    jge     .Lms_c2b
    movl    %r15d, %r8d
.Lms_c2b:
    leal    1(%r14), %eax
    cmpl    %r9d, %eax
    jge     .Lms_c3
    movl    %eax, %r9d
.Lms_c3:
    movl    %r8d, %r14d
    movl    %r9d, %r15d
    incl    %ebx
    jmp     .Lms_loop
.Lms_done:
    movl    %r14d, %eax
    cmpl    %r15d, %r14d
    jle     .Lms_ret
    movl    %r15d, %eax
.Lms_ret:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   minSwap, .-minSwap

    .section .note.GNU-stack,"",@progbits
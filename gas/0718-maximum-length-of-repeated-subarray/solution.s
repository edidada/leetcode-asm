# LeetCode 718. Maximum Length of Repeated Subarray
# int findLength(int *nums1, int nums1Size, int *nums2, int nums2Size)
# GAS (AT&T syntax) / System V AMD64 ABI

    .bss
    .align 16
dp718:
    .zero 2*1001*4

    .text
    .globl  findLength
    .type   findLength, @function
findLength:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    movq    %rdi, %r12
    movl    %esi, %ebx
    movq    %rdx, %r13
    movl    %ecx, %ebp
    leaq    dp718(%rip), %r14
    xorl    %ecx, %ecx
.Lfl_z:
    cmpl    $2002, %ecx
    jge     .Lfl_zd
    movl    $0, (%r14,%rcx,4)
    incl    %ecx
    jmp     .Lfl_z
.Lfl_zd:
    xorl    %eax, %eax
    xorl    %r8d, %r8d
.Lfl_row:
    cmpl    %ebx, %r8d
    jge     .Lfl_done
    movl    %r8d, %r9d
    andl    $1, %r9d
    imulq   $4004, %r9, %r9
    leaq    (%r14,%r9), %r10
    testq   %r9, %r9
    jne     .Lfl_p0
    leaq    4004(%r14), %r11
    jmp     .Lfl_cols
.Lfl_p0:
    movq    %r14, %r11
.Lfl_cols:
    xorl    %ecx, %ecx
    movl    (%r12,%r8,4), %r9d
.Lfl_col:
    cmpl    %ebp, %ecx
    jge     .Lfl_cold
    movl    (%r13,%rcx,4), %edx
    cmpl    %r9d, %edx
    jne     .Lfl_zero2
    movl    (%r11,%rcx,4), %edx
    incl    %edx
    movl    %edx, 4(%r10,%rcx,4)
    cmpl    %eax, %edx
    jle     .Lfl_n2
    movl    %edx, %eax
    jmp     .Lfl_n2
.Lfl_zero2:
    movl    $0, 4(%r10,%rcx,4)
.Lfl_n2:
    incl    %ecx
    jmp     .Lfl_col
.Lfl_cold:
    incl    %r8d
    jmp     .Lfl_row
.Lfl_done:
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   findLength, .-findLength

    .section .note.GNU-stack,"",@progbits

# LeetCode 713. Subarray Product Less Than K
# int numSubarrayProductLessThanK(int *nums, int numsSize, int k)
# GAS (AT&T syntax) / System V AMD64 ABI

    .text
    .globl  numSubarrayProductLessThanK
    .type   numSubarrayProductLessThanK, @function
numSubarrayProductLessThanK:
    pushq   %rbx
    movslq  %edx, %r11
    xorl    %ebx, %ebx
    cmpq    $1, %r11
    jle     .Lsp_zero
    movq    $1, %r8
    xorl    %ecx, %ecx
    xorl    %r9d, %r9d
.Lsp_loop:
    cmpl    %esi, %r9d
    jge     .Lsp_done
    movslq  (%rdi,%r9,4), %r10
    imulq   %r10, %r8
.Lsp_shrink:
    cmpq    %r11, %r8
    jl      .Lsp_add
    movslq  (%rdi,%rcx,4), %r10
    movq    %r8, %rax
    xorl    %edx, %edx
    divq    %r10
    movq    %rax, %r8
    incl    %ecx
    jmp     .Lsp_shrink
.Lsp_add:
    movl    %r9d, %r10d
    subl    %ecx, %r10d
    incl    %r10d
    addl    %r10d, %ebx
    incl    %r9d
    jmp     .Lsp_loop
.Lsp_done:
    movl    %ebx, %eax
    popq    %rbx
    ret
.Lsp_zero:
    xorl    %eax, %eax
    popq    %rbx
    ret
    .size   numSubarrayProductLessThanK, .-numSubarrayProductLessThanK

    .section .note.GNU-stack,"",@progbits

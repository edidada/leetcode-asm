# LeetCode 188. Best Time to Buy and Sell Stock IV
# int maxProfit188(int k, int *prices, int pricesSize)
# GAS (AT&T syntax) / System V AMD64 ABI

    .bss
    .align 4
buy188:  .zero 2020
sell188: .zero 2020

    .text
    .globl  maxProfit188
    .type   maxProfit188, @function
maxProfit188:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movl    %edi, %r12d
    movq    %rsi, %rbp
    movl    %edx, %r15d
    leaq    buy188(%rip), %r13
    leaq    sell188(%rip), %r14

    testl   %r15d, %r15d
    jz      .Lsp_zero

    movl    %r15d, %eax
    shrl    $1, %eax
    cmpl    %eax, %r12d
    jl      .Lsp_dp

    xorl    %eax, %eax
    movl    $1, %ecx
.Lsp_sum:
    cmpl    %r15d, %ecx
    jge     .Lsp_ret
    movl    (%rbp,%rcx,4), %edx
    movl    -4(%rbp,%rcx,4), %esi
    subl    %esi, %edx
    cmpl    $0, %edx
    jle     .Lsp_sum_next
    addl    %edx, %eax
.Lsp_sum_next:
    incl    %ecx
    jmp     .Lsp_sum

.Lsp_dp:
    xorl    %ecx, %ecx
.Lsp_init:
    cmpl    %r12d, %ecx
    jg      .Lsp_init_done
    movl    $0xc0000000, (%r13,%rcx,4)
    movl    $0, (%r14,%rcx,4)
    incl    %ecx
    jmp     .Lsp_init
.Lsp_init_done:
    xorl    %ebx, %ebx
.Lsp_ploop:
    cmpl    %r15d, %ebx
    jge     .Lsp_fin
    movl    (%rbp,%rbx,4), %r8d
    movl    $1, %ecx
.Lsp_jloop:
    cmpl    %r12d, %ecx
    jg      .Lsp_jdone
    movl    (%r13,%rcx,4), %eax
    addl    %r8d, %eax
    movl    (%r14,%rcx,4), %edx
    cmpl    %edx, %eax
    jle     .Lsp_sk
    movl    %eax, (%r14,%rcx,4)
.Lsp_sk:
    movl    -4(%r14,%rcx,4), %eax
    subl    %r8d, %eax
    movl    (%r13,%rcx,4), %edx
    cmpl    %edx, %eax
    jle     .Lsp_bk
    movl    %eax, (%r13,%rcx,4)
.Lsp_bk:
    incl    %ecx
    jmp     .Lsp_jloop
.Lsp_jdone:
    incl    %ebx
    jmp     .Lsp_ploop
.Lsp_fin:
    movl    (%r14,%r12,4), %eax
    jmp     .Lsp_ret
.Lsp_zero:
    xorl    %eax, %eax
.Lsp_ret:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   maxProfit188, .-maxProfit188

    .section .note.GNU-stack,"",@progbits
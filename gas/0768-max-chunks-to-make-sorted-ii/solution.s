# LeetCode 768. Max Chunks To Make Sorted II
# int maxChunksToSorted(int *arr, int arrSize)
#
# 前缀最大值 pmax[i] 与后缀最小值 smin[i]；若 pmax[i] <= smin[i+1]，
# 说明切在 i 与 i+1 之间不会破坏全局有序，可以多切一刀。
#
# System V AMD64 ABI: rdi = arr, esi = arrSize, 返回值 eax

    .text
    .globl  maxChunksToSorted
    .type   maxChunksToSorted, @function
maxChunksToSorted:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14

    movq    %rdi, %rbx
    movl    %esi, %r12d

    leaq    g_pmax(%rip), %rdi
    xorl    %ecx, %ecx
    xorl    %eax, %eax
.Lmc2_pmax:
    cmpl    %r12d, %ecx
    jge     .Lmc2_smin_init
    movslq  %ecx, %rdx
    movl    (%rbx,%rdx,4), %esi
    cmpl    %eax, %esi
    jle     .Lmc2_pstore
    movl    %esi, %eax
.Lmc2_pstore:
    movl    %eax, (%rdi,%rdx,4)
    incl    %ecx
    jmp     .Lmc2_pmax

.Lmc2_smin_init:
    leaq    g_smin(%rip), %rdi
    movl    %r12d, %ecx
    decl    %ecx
    movl    $0x7fffffff, %eax
.Lmc2_smin:
    testl   %ecx, %ecx
    js      .Lmc2_count
    movslq  %ecx, %rdx
    movl    (%rbx,%rdx,4), %esi
    cmpl    %eax, %esi
    jge     .Lmc2_sstore
    movl    %esi, %eax
.Lmc2_sstore:
    movl    %eax, (%rdi,%rdx,4)
    decl    %ecx
    jmp     .Lmc2_smin

.Lmc2_count:
    movl    $1, %r13d
    xorl    %ecx, %ecx
.Lmc2_loop:
    movl    %r12d, %eax
    decl    %eax
    cmpl    %eax, %ecx
    jge     .Lmc2_done
    movslq  %ecx, %rdx
    leaq    g_pmax(%rip), %rdi
    movl    (%rdi,%rdx,4), %eax
    leaq    g_smin(%rip), %rdi
    movl    4(%rdi,%rdx,4), %esi
    cmpl    %esi, %eax
    jg      .Lmc2_lnext
    incl    %r13d
.Lmc2_lnext:
    incl    %ecx
    jmp     .Lmc2_loop
.Lmc2_done:
    movl    %r13d, %eax

    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   maxChunksToSorted, .-maxChunksToSorted

    .bss
    .align  4
g_pmax:
    .zero   40000
g_smin:
    .zero   40000

    .section .note.GNU-stack,"",@progbits

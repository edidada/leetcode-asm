# LeetCode 324. Wiggle Sort II
# void wiggleSort(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 计数排序（值域 0..5000）后反序交错填充。

    .bss
    .align 4
cnt324: .zero 20008
tmp324: .zero 20008

    .text
    .globl  wiggleSort
    .type   wiggleSort, @function
wiggleSort:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12
    movl    %esi, %r13d
    leaq    cnt324(%rip), %r14
    leaq    tmp324(%rip), %r15

    xorl    %ecx, %ecx
.Lws_zc:
    cmpl    $5001, %ecx
    jge     .Lws_zc_done
    movl    $0, (%r14,%rcx,4)
    incl    %ecx
    jmp     .Lws_zc
.Lws_zc_done:
    xorl    %ebx, %ebx
.Lws_count:
    cmpl    %r13d, %ebx
    jge     .Lws_count_done
    movslq  %ebx, %rax
    movl    (%r12,%rax,4), %edx
    incl    (%r14,%rdx,4)
    incl    %ebx
    jmp     .Lws_count
.Lws_count_done:
    xorl    %ebx, %ebx
    xorl    %ecx, %ecx
.Lws_fill:
    cmpl    $5001, %ecx
    jge     .Lws_fill_done
    movl    (%r14,%rcx,4), %eax
.Lws_fill_k:
    cmpl    $0, %eax
    jle     .Lws_fill_next
    movl    %ecx, (%r15,%rbx,4)
    incl    %ebx
    decl    %eax
    jmp     .Lws_fill_k
.Lws_fill_next:
    incl    %ecx
    jmp     .Lws_fill
.Lws_fill_done:
    movl    %r13d, %r10d
    incl    %r10d
    shrl    $1, %r10d
    movl    %r10d, %ebp
    decl    %ebp
    xorl    %ebx, %ebx
.Lws_even:
    cmpl    $0, %ebp
    jl      .Lws_even_done
    movl    (%r15,%rbp,4), %eax
    movl    %eax, (%r12,%rbx,4)
    addl    $2, %ebx
    decl    %ebp
    jmp     .Lws_even
.Lws_even_done:
    movl    %r13d, %ebp
    decl    %ebp
    movl    $1, %ebx
.Lws_odd:
    cmpl    %r10d, %ebp
    jl      .Lws_odd_done
    movl    (%r15,%rbp,4), %edx
    movl    %edx, (%r12,%rbx,4)
    addl    $2, %ebx
    decl    %ebp
    jmp     .Lws_odd
.Lws_odd_done:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   wiggleSort, .-wiggleSort

    .section .note.GNU-stack,"",@progbits
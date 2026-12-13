# LeetCode 725. Split Linked List in Parts
# struct ListNode **splitListToParts(struct ListNode *head, int k, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI

    .bss
    .align 8
out725:
    .zero 128*8

    .text
    .globl  splitListToParts
    .type   splitListToParts, @function
splitListToParts:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    movq    %rdi, %r12
    movl    %esi, %r13d
    movq    %rdx, %r14
    xorl    %ebx, %ebx
    movq    %r12, %rax
.Leo_l:
    testq   %rax, %rax
    jz      .Leo_ld
    movq    8(%rax), %rax
    incl    %ebx
    jmp     .Leo_l
.Leo_ld:
    movl    %ebx, %eax
    xorl    %edx, %edx
    divl    %r13d
    movl    %eax, %ebp
    movl    %edx, %ecx
    leaq    out725(%rip), %r8
    movq    %r12, %r9
    xorl    %r10d, %r10d
.Leo_loop:
    cmpl    %r13d, %r10d
    jge     .Leo_done
    movq    %r9, (%r8,%r10,8)
    movl    %ebp, %eax
    cmpl    %ecx, %r10d
    jge     .Leo_nos
    incl    %eax
.Leo_nos:
    movl    %eax, %r11d
    testl   %r11d, %r11d
    jz      .Leo_nextpart
    decl    %r11d
.Leo_w:
    testl   %r11d, %r11d
    jz      .Leo_cut
    movq    8(%r9), %r9
    decl    %r11d
    jmp     .Leo_w
.Leo_cut:
    movq    8(%r9), %rax
    movq    $0, 8(%r9)
    movq    %rax, %r9
.Leo_nextpart:
    incl    %r10d
    jmp     .Leo_loop
.Leo_done:
    movl    %r13d, (%r14)
    leaq    out725(%rip), %rax
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   splitListToParts, .-splitListToParts

    .section .note.GNU-stack,"",@progbits

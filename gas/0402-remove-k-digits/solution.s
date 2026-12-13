# LeetCode 402. Remove K Digits
# char *removeKdigits(char *num, int k)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 单调栈 + 去前导零。

    .bss
    stk402: .zero 100002
    out402: .zero 100002

    .text
    .globl  removeKdigits
    .type   removeKdigits, @function
removeKdigits:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12
    movl    %esi, %r13d
    leaq    stk402(%rip), %r14
    leaq    out402(%rip), %r15

    xorl    %ebx, %ebx
    xorl    %ecx, %ecx
.Lrk_scan:
    movzbl  (%r12,%rcx), %eax
    testb   %al, %al
    jz      .Lrk_scan_done
    movl    %eax, %ebp
.Lrk_pop:
    cmpl    $0, %r13d
    jle     .Lrk_push
    testl   %ebx, %ebx
    jz      .Lrk_push
    movzbl  -1(%r14,%rbx), %eax
    cmpl    %ebp, %eax
    jle     .Lrk_push
    decl    %ebx
    decl    %r13d
    jmp     .Lrk_pop
.Lrk_push:
    movb    %bpl, (%r14,%rbx)
    incl    %ebx
    incl    %ecx
    jmp     .Lrk_scan
.Lrk_scan_done:
    subl    %r13d, %ebx
    cmpl    $0, %ebx
    jge     .Lrk_strip
    xorl    %ebx, %ebx
.Lrk_strip:
    xorl    %ecx, %ecx
.Lrk_strip_loop:
    cmpl    %ebx, %ecx
    jge     .Lrk_zero
    cmpb    $48, (%r14,%rcx)
    jne     .Lrk_emit
    incl    %ecx
    jmp     .Lrk_strip_loop
.Lrk_zero:
    movb    $48, (%r15)
    movb    $0, 1(%r15)
    movq    %r15, %rax
    jmp     .Lrk_ret
.Lrk_emit:
    xorl    %edx, %edx
.Lrk_emit_loop:
    cmpl    %ebx, %ecx
    jge     .Lrk_emit_done
    movb    (%r14,%rcx), %al
    movb    %al, (%r15,%rdx)
    incl    %ecx
    incl    %edx
    jmp     .Lrk_emit_loop
.Lrk_emit_done:
    movb    $0, (%r15,%rdx)
    movq    %r15, %rax
.Lrk_ret:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   removeKdigits, .-removeKdigits

    .section .note.GNU-stack,"",@progbits
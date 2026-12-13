# LeetCode 316. Remove Duplicate Letters
# char *removeDuplicateLetters(char *s)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 单调栈 + 最后出现位置。

    .bss
    .align 4
last316: .zero 104
used316: .zero 104
stk316:  .zero 64
o316:    .zero 64

    .text
    .globl  removeDuplicateLetters
    .type   removeDuplicateLetters, @function
removeDuplicateLetters:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12
    leaq    last316(%rip), %r13
    leaq    used316(%rip), %r14
    leaq    stk316(%rip), %r15
    leaq    o316(%rip), %rbp

    xorl    %ecx, %ecx
.Lrdl_zinit:
    cmpl    $26, %ecx
    jge     .Lrdl_zinit_done
    movl    $-1, (%r13,%rcx,4)
    movl    $0, (%r14,%rcx,4)
    incl    %ecx
    jmp     .Lrdl_zinit
.Lrdl_zinit_done:
    xorl    %ecx, %ecx
.Lrdl_last:
    movzbl  (%r12,%rcx), %eax
    testb   %al, %al
    jz      .Lrdl_last_done
    subl    $97, %eax
    movl    %ecx, (%r13,%rax,4)
    incl    %ecx
    jmp     .Lrdl_last
.Lrdl_last_done:
    xorl    %ebx, %ebx
    xorl    %ecx, %ecx
.Lrdl_scan:
    movzbl  (%r12,%rcx), %eax
    testb   %al, %al
    jz      .Lrdl_scan_done
    subl    $97, %eax
    movl    %eax, %r8d
    cmpl    $0, (%r14,%r8,4)
    jne     .Lrdl_s_next
    movl    $1, (%r14,%r8,4)
.Lrdl_pop:
    testl   %ebx, %ebx
    jz      .Lrdl_push
    movzbl  -1(%r15,%rbx), %eax
    cmpl    %r8d, %eax
    jle     .Lrdl_push
    movl    (%r13,%rax,4), %edx
    cmpl    %ecx, %edx
    jle     .Lrdl_push
    movl    $0, (%r14,%rax,4)
    decl    %ebx
    jmp     .Lrdl_pop
.Lrdl_push:
    movb    %r8b, (%r15,%rbx)
    incl    %ebx
.Lrdl_s_next:
    incl    %ecx
    jmp     .Lrdl_scan
.Lrdl_scan_done:
    xorl    %ecx, %ecx
.Lrdl_out:
    cmpl    %ebx, %ecx
    jge     .Lrdl_out_done
    movb    (%r15,%rcx), %al
    addb    $97, %al
    movb    %al, (%rbp,%rcx)
    incl    %ecx
    jmp     .Lrdl_out
.Lrdl_out_done:
    movb    $0, (%rbp,%rbx)
    movq    %rbp, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   removeDuplicateLetters, .-removeDuplicateLetters

    .section .note.GNU-stack,"",@progbits
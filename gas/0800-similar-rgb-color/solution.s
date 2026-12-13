# LeetCode 800. Similar RGB Color
# char *similarRGB(char *color)
# GAS (AT&T syntax) / System V AMD64 ABI

    .bss
    .align 8
out800:
    .zero 8

    .text
    .globl  similarRGB
    .type   similarRGB, @function
similarRGB:
    pushq   %rbp
    pushq   %rbx
    pushq   %r12
    movq    %rdi, %r12
    leaq    out800(%rip), %rbp
    movb    $35, (%rbp)
    movl    $1, %ebx
    movl    $1, %ecx
    movl    $3, %r10d
.Lrgb_loop:
    testl   %r10d, %r10d
    jz      .Lrgb_done
    movzbl  (%r12,%rcx), %edi
    call    .Lrgb_hexv
    shll    $4, %eax
    movl    %eax, %esi
    movzbl  1(%r12,%rcx), %edi
    call    .Lrgb_hexv
    addl    %eax, %esi
    addl    $8, %esi
    movl    %esi, %eax
    xorl    %edx, %edx
    movl    $17, %edi
    divl    %edi
    cmpl    $15, %eax
    jbe     .Lrgb_ok
    movl    $15, %eax
.Lrgb_ok:
    movl    %eax, %edi
    movl    %edi, %esi
    call    .Lrgb_emitd
    movl    %edi, %esi
    call    .Lrgb_emitd
    addq    $2, %rcx
    decl    %r10d
    jmp     .Lrgb_loop
.Lrgb_done:
    movb    $0, (%rbp,%rbx)
    movq    %rbp, %rax
    popq    %r12
    popq    %rbx
    popq    %rbp
    ret
.Lrgb_hexv:
    movl    %edi, %eax
    subl    $48, %eax
    cmpl    $9, %eax
    jbe     .Lrgb_hv_r
    movl    %edi, %eax
    orl     $0x20, %eax
    subl    $87, %eax
.Lrgb_hv_r:
    ret
.Lrgb_emitd:
    movl    %esi, %edx
    cmpl    $10, %edx
    jb      .Lrgb_em1
    addl    $87, %edx
    jmp     .Lrgb_em2
.Lrgb_em1:
    addl    $48, %edx
.Lrgb_em2:
    movb    %dl, (%rbp,%rbx)
    incl    %ebx
    ret
    .size   similarRGB, .-similarRGB

    .section .note.GNU-stack,"",@progbits

# LeetCode 482. License Key Formatting
# char *licenseKeyFormatting(char *s, int k)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 先数出有效字符数，算出首组长度，再顺序写入大写字母并在组间补 '-'。

    .bss
    .align  8
buf482:
    .zero   20000

    .text
    .globl  licenseKeyFormatting
    .type   licenseKeyFormatting, @function
licenseKeyFormatting:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movl    %esi, %r13d
    xorl    %ecx, %ecx
    xorl    %r8d, %r8d
.Llk_cnt:
    movzbl  (%r12,%rcx), %eax
    testb   %al, %al
    jz      .Llk_cntd
    cmpb    $45, %al
    je      .Llk_cntn
    incl    %r8d
.Llk_cntn:
    incl    %ecx
    jmp     .Llk_cnt
.Llk_cntd:
    leaq    buf482(%rip), %r14
    testl   %r8d, %r8d
    jz      .Llk_empty
    movl    %r8d, %eax
    xorl    %edx, %edx
    divl    %r13d
    movl    %edx, %r15d
    testl   %r15d, %r15d
    jnz     .Llk_fl
    movl    %r13d, %r15d
.Llk_fl:
    xorl    %ecx, %ecx
    xorl    %ebx, %ebx
.Llk_w:
    cmpl    %r8d, %ebx
    jge     .Llk_wd
    movzbl  (%r12,%rcx), %eax
    incl    %ecx
    cmpb    $45, %al
    je      .Llk_w
    cmpb    $97, %al
    jb      .Llk_up
    cmpb    $122, %al
    ja      .Llk_up
    subb    $32, %al
.Llk_up:
    testl   %r15d, %r15d
    jnz     .Llk_put
    movb    $45, (%r14)
    incq    %r14
    movl    %r13d, %r15d
.Llk_put:
    movb    %al, (%r14)
    incq    %r14
    decl    %r15d
    incl    %ebx
    jmp     .Llk_w
.Llk_wd:
    movb    $0, (%r14)
    jmp     .Llk_ret
.Llk_empty:
    movb    $0, (%r14)
.Llk_ret:
    leaq    buf482(%rip), %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   licenseKeyFormatting, .-licenseKeyFormatting

    .section .note.GNU-stack,"",@progbits

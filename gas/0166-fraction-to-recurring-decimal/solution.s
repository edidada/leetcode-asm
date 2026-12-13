# LeetCode 166. Fraction to Recurring Decimal
# char *fractionToDecimal(int numerator, int denominator)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 64 位整数 + 长除法；用 4096 桶的线性探测哈希记录余数首次出现位置，检测循环节。

    .bss
    .align  8
ftd166:
    .zero   4096
keys166:
    .zero   4096*8
vals166:
    .zero   4096*4

    .text
    .globl  fractionToDecimal
    .type   fractionToDecimal, @function
fractionToDecimal:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    movslq  %edi, %r12
    movslq  %esi, %r13
    leaq    ftd166(%rip), %r14
    xorl    %ebx, %ebx
    testq   %r12, %r12
    jne     .Lfd_nz
    movb    $48, (%r14)
    movb    $0, 1(%r14)
    movq    %r14, %rax
    jmp     .Lfd_ret
.Lfd_nz:
    xorl    %ebp, %ebp
    testq   %r12, %r12
    jns     .Lfd_p1
    negq    %r12
    xorl    $1, %ebp
.Lfd_p1:
    testq   %r13, %r13
    jns     .Lfd_p2
    negq    %r13
    xorl    $1, %ebp
.Lfd_p2:
    testl   %ebp, %ebp
    jz      .Lfd_nosign
    movb    $45, (%r14)
    incl    %ebx
.Lfd_nosign:
    movq    %r12, %rax
    xorl    %edx, %edx
    divq    %r13
    movq    %rdx, %rbp
    movq    %rax, %r10
    testq   %r10, %r10
    jnz     .Lfd_idig
    movb    $48, (%r14,%rbx)
    incl    %ebx
    jmp     .Lfd_idone
.Lfd_idig:
    subq    $32, %rsp
    xorl    %ecx, %ecx
.Lfd_d1:
    movq    %r10, %rax
    xorl    %edx, %edx
    movl    $10, %r11d
    divq    %r11
    addb    $48, %dl
    movb    %dl, (%rsp,%rcx)
    incl    %ecx
    movq    %rax, %r10
    testq   %r10, %r10
    jnz     .Lfd_d1
.Lfd_d2:
    decl    %ecx
    movb    (%rsp,%rcx), %dl
    movb    %dl, (%r14,%rbx)
    incl    %ebx
    testl   %ecx, %ecx
    jnz     .Lfd_d2
    addq    $32, %rsp
.Lfd_idone:
    testq   %rbp, %rbp
    jz      .Lfd_end
    movb    $46, (%r14,%rbx)
    incl    %ebx
    leaq    keys166(%rip), %r8
    xorl    %ecx, %ecx
.Lfd_hc:
    movq    $0, (%r8,%rcx,8)
    incl    %ecx
    cmpl    $4096, %ecx
    jl      .Lfd_hc
.Lfd_frac:
    movq    %rbp, %rax
    andl    $4095, %eax
.Lfd_lk:
    movq    (%r8,%rax,8), %rcx
    testq   %rcx, %rcx
    jz      .Lfd_ins
    cmpq    %rbp, %rcx
    je      .Lfd_found
    incl    %eax
    andl    $4095, %eax
    jmp     .Lfd_lk
.Lfd_ins:
    movq    %rbp, (%r8,%rax,8)
    leaq    vals166(%rip), %r9
    movl    %ebx, (%r9,%rax,4)
    imulq   $10, %rbp, %rbp
    movq    %rbp, %rax
    xorl    %edx, %edx
    divq    %r13
    movq    %rdx, %rbp
    addb    $48, %al
    movb    %al, (%r14,%rbx)
    incl    %ebx
    testq   %rbp, %rbp
    jnz     .Lfd_frac
    jmp     .Lfd_end
.Lfd_found:
    leaq    vals166(%rip), %r9
    movl    (%r9,%rax,4), %ecx
    movl    %ebx, %edx
.Lfd_sh:
    cmpl    %ecx, %edx
    jle     .Lfd_shd
    movb    -1(%r14,%rdx), %al
    movb    %al, (%r14,%rdx)
    decl    %edx
    jmp     .Lfd_sh
.Lfd_shd:
    movb    $40, (%r14,%rcx)
    incl    %ebx
    movb    $41, (%r14,%rbx)
    incl    %ebx
.Lfd_end:
    movb    $0, (%r14,%rbx)
    movq    %r14, %rax
.Lfd_ret:
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   fractionToDecimal, .-fractionToDecimal

    .section .note.GNU-stack,"",@progbits

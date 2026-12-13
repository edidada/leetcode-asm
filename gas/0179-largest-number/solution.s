# LeetCode 179. Largest Number
# char *largestNumber(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 全部转成字符串，按 a+b > b+a 的字典序排序后拼接；全 0 时返回 "0"。

    .bss
    .align  8
strs179:
    .zero   100*12
ptrs179:
    .zero   100*8
ab179:
    .zero   32
ba179:
    .zero   32
out179:
    .zero   1300

    .text
    .globl  largestNumber
    .type   largestNumber, @function
largestNumber:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    movq    %rdi, %r12
    movl    %esi, %r13d
    leaq    strs179(%rip), %r14
    xorl    %ebx, %ebx
.Lln_mk:
    cmpl    %r13d, %ebx
    jge     .Lln_mkd
    movl    (%r12,%rbx,4), %eax
    movl    %ebx, %ecx
    imull   $12, %ecx, %ecx
    leaq    (%r14,%rcx), %r8
    movb    $0, 11(%r8)
    movl    $11, %r9d
    testl   %eax, %eax
    jnz     .Lln_md
    movb    $48, (%r8)
    movb    $0, 1(%r8)
    jmp     .Lln_mkn
.Lln_md:
    movl    $10, %r10d
.Lln_dg:
    xorl    %edx, %edx
    divl    %r10d
    addb    $48, %dl
    decl    %r9d
    movb    %dl, (%r8,%r9)
    testl   %eax, %eax
    jnz     .Lln_dg
    xorl    %ecx, %ecx
.Lln_mv:
    cmpl    $11, %r9d
    jge     .Lln_mvd
    movb    (%r8,%r9), %al
    movb    %al, (%r8,%rcx)
    incl    %r9d
    incl    %ecx
    jmp     .Lln_mv
.Lln_mvd:
    movb    $0, (%r8,%rcx)
.Lln_mkn:
    leaq    ptrs179(%rip), %rdx
    movq    %rbx, %rcx
    movq    %r8, (%rdx,%rcx,8)
    incl    %ebx
    jmp     .Lln_mk
.Lln_mkd:
    leaq    ptrs179(%rip), %rdi
    movq    %r13, %rsi
    movl    $8, %edx
    leaq    cmp_big(%rip), %rcx
    call    qsort@PLT
    leaq    out179(%rip), %r14
    xorl    %ebx, %ebx
    xorl    %ebp, %ebp
.Lln_cat:
    cmpl    %r13d, %ebp
    jge     .Lln_catd
    leaq    ptrs179(%rip), %rdx
    movq    (%rdx,%rbp,8), %r8
.Lln_cp:
    movb    (%r8), %al
    testb   %al, %al
    jz      .Lln_cpd
    movb    %al, (%r14,%rbx)
    incq    %r8
    incl    %ebx
    jmp     .Lln_cp
.Lln_cpd:
    incl    %ebp
    jmp     .Lln_cat
.Lln_catd:
    movb    $0, (%r14,%rbx)
    cmpb    $48, (%r14)
    jne     .Lln_fin
    movb    $0, 1(%r14)
.Lln_fin:
    movq    %r14, %rax
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   largestNumber, .-largestNumber

cmp_big:
    movq    (%rdi), %r8
    movq    (%rsi), %r9
    leaq    ab179(%rip), %r10
    movq    %r8, %rcx
.Lcb_a1:
    movb    (%rcx), %al
    testb   %al, %al
    jz      .Lcb_a1d
    movb    %al, (%r10)
    incq    %r10
    incq    %rcx
    jmp     .Lcb_a1
.Lcb_a1d:
    movq    %r9, %rcx
.Lcb_a2:
    movb    (%rcx), %al
    testb   %al, %al
    jz      .Lcb_a2d
    movb    %al, (%r10)
    incq    %r10
    incq    %rcx
    jmp     .Lcb_a2
.Lcb_a2d:
    movb    $0, (%r10)
    leaq    ba179(%rip), %r11
    movq    %r9, %rcx
.Lcb_b1:
    movb    (%rcx), %al
    testb   %al, %al
    jz      .Lcb_b1d
    movb    %al, (%r11)
    incq    %r11
    incq    %rcx
    jmp     .Lcb_b1
.Lcb_b1d:
    movq    %r8, %rcx
.Lcb_b2:
    movb    (%rcx), %al
    testb   %al, %al
    jz      .Lcb_b2d
    movb    %al, (%r11)
    incq    %r11
    incq    %rcx
    jmp     .Lcb_b2
.Lcb_b2d:
    movb    $0, (%r11)
    leaq    ab179(%rip), %r10
    leaq    ba179(%rip), %r11
    xorl    %ecx, %ecx
.Lcb_k:
    movb    (%r10,%rcx), %al
    movb    (%r11,%rcx), %dl
    cmpb    %dl, %al
    jl      .Lcb_less
    jg      .Lcb_more
    testb   %al, %al
    jz      .Lcb_same
    incq    %rcx
    jmp     .Lcb_k
.Lcb_less:
    movl    $1, %eax
    ret
.Lcb_more:
    movl    $-1, %eax
    ret
.Lcb_same:
    xorl    %eax, %eax
    ret

    .section .note.GNU-stack,"",@progbits
# LeetCode 828. Count Unique Characters of All Substrings of a Given String
# int uniqueLetterString(char *s)
# GAS (AT&T syntax) / System V AMD64 ABI

    .bss
    .align 16
pre828:
    .zero 10240*4
nxt828:
    .zero 32*4

    .text
    .globl  uniqueLetterString
    .type   uniqueLetterString, @function
uniqueLetterString:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    leaq    pre828(%rip), %r14
    xorl    %r13d, %r13d
.Lul_len:
    cmpb    $0, (%r12,%r13)
    je      .Lul_lend
    incl    %r13d
    jmp     .Lul_len
.Lul_lend:
    leaq    nxt828(%rip), %r15
    xorl    %ecx, %ecx
.Lul_ini:
    cmpl    $26, %ecx
    jge     .Lul_inid
    movl    $-1, (%r15,%rcx,4)
    incl    %ecx
    jmp     .Lul_ini
.Lul_inid:
    xorl    %ecx, %ecx
.Lul_lp:
    cmpl    %r13d, %ecx
    jge     .Lul_lpd
    movzbl  (%r12,%rcx), %eax
    subl    $65, %eax
    movl    (%r15,%rax,4), %edx
    movl    %edx, (%r14,%rcx,4)
    movl    %ecx, (%r15,%rax,4)
    incl    %ecx
    jmp     .Lul_lp
.Lul_lpd:
    xorl    %ecx, %ecx
.Lul_ini2:
    cmpl    $26, %ecx
    jge     .Lul_ini2d
    movl    %r13d, (%r15,%rcx,4)
    incl    %ecx
    jmp     .Lul_ini2
.Lul_ini2d:
    xorl    %ebp, %ebp
    movl    %r13d, %ecx
    decl    %ecx
.Lul_rp:
    testl   %ecx, %ecx
    js      .Lul_rpd
    movzbl  (%r12,%rcx), %eax
    subl    $65, %eax
    movl    (%r15,%rax,4), %edx
    movl    %ecx, %esi
    subl    (%r14,%rcx,4), %esi
    movl    %edx, %edi
    subl    %ecx, %edi
    imull   %edi, %esi
    addl    %esi, %ebp
    movl    %ecx, (%r15,%rax,4)
    decl    %ecx
    jmp     .Lul_rp
.Lul_rpd:
    movl    %ebp, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   uniqueLetterString, .-uniqueLetterString

    .section .note.GNU-stack,"",@progbits

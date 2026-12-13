# LeetCode 764. Largest Plus Sign
# int orderOfLargestPlusSign(int n, int **mines, int minesSize, int *minesColSize)
# GAS (AT&T syntax) / System V AMD64 ABI

    .bss
    .align 16
g764:
    .zero 250000
h764:
    .zero 250000*4
v764:
    .zero 250000*4

    .text
    .globl  orderOfLargestPlusSign
    .type   orderOfLargestPlusSign, @function
orderOfLargestPlusSign:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movl    %edi, %r12d
    movq    %rsi, %rbx
    movl    %edx, %ebp
    leaq    g764(%rip), %r13
    leaq    h764(%rip), %r14
    leaq    v764(%rip), %r15
    movl    %r12d, %ecx
    imull   %ecx, %ecx
    movq    %r13, %rdi
    movb    $1, %al
    rep     stosb
    xorl    %ecx, %ecx
.Lps_mine:
    cmpl    %ebp, %ecx
    jge     .Lps_mined
    movq    (%rbx,%rcx,8), %rax
    movl    (%rax), %edx
    movl    4(%rax), %esi
    imull   %r12d, %edx
    addl    %esi, %edx
    movb    $0, (%r13,%rdx)
    incl    %ecx
    jmp     .Lps_mine
.Lps_mined:
    xorl    %r8d, %r8d
.Lps_row:
    cmpl    %r12d, %r8d
    jge     .Lps_rowd
    movl    %r8d, %r9d
    imull   %r12d, %r9d
    xorl    %edx, %edx
    xorl    %ecx, %ecx
.Lps_rl:
    cmpl    %r12d, %ecx
    jge     .Lps_rld
    movl    %r9d, %eax
    addl    %ecx, %eax
    cmpb    $0, (%r13,%rax)
    je      .Lps_rz
    incl    %edx
    jmp     .Lps_rs
.Lps_rz:
    xorl    %edx, %edx
.Lps_rs:
    movl    %edx, (%r14,%rax,4)
    incl    %ecx
    jmp     .Lps_rl
.Lps_rld:
    xorl    %edx, %edx
    movl    %r12d, %ecx
    decl    %ecx
.Lps_rr:
    testl   %ecx, %ecx
    js      .Lps_rrd
    movl    %r9d, %eax
    addl    %ecx, %eax
    cmpb    $0, (%r13,%rax)
    je      .Lps_rz2
    incl    %edx
    jmp     .Lps_rs2
.Lps_rz2:
    xorl    %edx, %edx
.Lps_rs2:
    movl    (%r14,%rax,4), %esi
    cmpl    %esi, %edx
    jge     .Lps_rs3
    movl    %edx, (%r14,%rax,4)
.Lps_rs3:
    decl    %ecx
    jmp     .Lps_rr
.Lps_rrd:
    incl    %r8d
    jmp     .Lps_row
.Lps_rowd:
    xorl    %ecx, %ecx
.Lps_col:
    cmpl    %r12d, %ecx
    jge     .Lps_cold
    xorl    %edx, %edx
    xorl    %r8d, %r8d
.Lps_cu:
    cmpl    %r12d, %r8d
    jge     .Lps_cud
    movl    %r8d, %eax
    imull   %r12d, %eax
    addl    %ecx, %eax
    cmpb    $0, (%r13,%rax)
    je      .Lps_cz
    incl    %edx
    jmp     .Lps_cs
.Lps_cz:
    xorl    %edx, %edx
.Lps_cs:
    movl    %edx, (%r15,%rax,4)
    incl    %r8d
    jmp     .Lps_cu
.Lps_cud:
    xorl    %edx, %edx
    movl    %r12d, %r8d
    decl    %r8d
.Lps_cd2:
    testl   %r8d, %r8d
    js      .Lps_cdd
    movl    %r8d, %eax
    imull   %r12d, %eax
    addl    %ecx, %eax
    cmpb    $0, (%r13,%rax)
    je      .Lps_cz2
    incl    %edx
    jmp     .Lps_cs2
.Lps_cz2:
    xorl    %edx, %edx
.Lps_cs2:
    movl    (%r15,%rax,4), %esi
    cmpl    %esi, %edx
    jge     .Lps_cs3
    movl    %edx, (%r15,%rax,4)
.Lps_cs3:
    decl    %r8d
    jmp     .Lps_cd2
.Lps_cdd:
    incl    %ecx
    jmp     .Lps_col
.Lps_cold:
    xorl    %eax, %eax
    movl    %r12d, %ecx
    imull   %ecx, %ecx
    xorl    %edx, %edx
.Lps_best:
    cmpl    %ecx, %edx
    jge     .Lps_bestd
    movl    (%r14,%rdx,4), %r8d
    movl    (%r15,%rdx,4), %r9d
    cmpl    %r8d, %r9d
    jge     .Lps_bm
    movl    %r9d, %r8d
.Lps_bm:
    cmpl    %eax, %r8d
    jle     .Lps_bn
    movl    %r8d, %eax
.Lps_bn:
    incl    %edx
    jmp     .Lps_best
.Lps_bestd:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   orderOfLargestPlusSign, .-orderOfLargestPlusSign

    .section .note.GNU-stack,"",@progbits

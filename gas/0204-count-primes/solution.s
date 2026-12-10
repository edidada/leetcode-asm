# LeetCode 204. Count Primes
# int countPrimes(int n)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = n, 返回值 eax
# 埃氏筛：标记 2 起所有倍数，最后统计未标记个数

    .text
    .globl  countPrimes
    .type   countPrimes, @function
countPrimes:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    movl    %edi, %r12d
    cmpl    $2, %r12d
    jle     .Lcp_zero
    leaq    cp_sieve(%rip), %rbx
    xorl    %ecx, %ecx
.Lcp_clr:
    cmpl    %r12d, %ecx
    jge     .Lcp_clr_done
    movb    $0, (%rbx,%rcx)
    incl    %ecx
    jmp     .Lcp_clr
.Lcp_clr_done:
    movl    $2, %ecx
.Lcp_outer:
    movl    %ecx, %eax
    imull   %ecx, %eax
    cmpl    %r12d, %eax
    jge     .Lcp_count_setup
    cmpb    $0, (%rbx,%rcx)
    jne     .Lcp_next_i
    movl    %eax, %r8d
.Lcp_mark:
    cmpl    %r12d, %r8d
    jge     .Lcp_next_i
    movb    $1, (%rbx,%r8)
    addl    %ecx, %r8d
    jmp     .Lcp_mark
.Lcp_next_i:
    incl    %ecx
    jmp     .Lcp_outer
.Lcp_count_setup:
    xorl    %eax, %eax
    movl    $2, %ecx
.Lcp_count:
    cmpl    %r12d, %ecx
    jge     .Lcp_done
    cmpb    $0, (%rbx,%rcx)
    jne     .Lcp_c_next
    incl    %eax
.Lcp_c_next:
    incl    %ecx
    jmp     .Lcp_count
.Lcp_done:
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
.Lcp_zero:
    xorl    %eax, %eax
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   countPrimes, .-countPrimes

    .bss
cp_sieve:
    .zero   5000016

    .section .note.GNU-stack,"",@progbits
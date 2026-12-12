# LeetCode 873. Length of Longest Fibonacci Subsequence
# int lenLongestFibSubseq(int *arr, int arrSize)
#
# dp[i][j] = 以 arr[i], arr[j] 结尾的斐波那契序列长度。
# 对每个 (i<j) 二分查找 arr[j]-arr[i] 是否在 arr[:i] 中，出现则 dp[i][j] = dp[k][i] + 1。
#
# System V AMD64 ABI: rdi = arr, esi = arrSize, 返回值 eax

    .text
    .globl  lenLongestFibSubseq
    .type   lenLongestFibSubseq, @function
lenLongestFibSubseq:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movq    %rdi, %rbx
    movl    %esi, %r12d

    # 清空 dp（n*n 个 dword）
    movl    %r12d, %eax
    imull   %r12d, %eax
    leaq    dp(%rip), %rdi
    xorl    %ecx, %ecx
.Llf_clr:
    cmpl    %eax, %ecx
    jge     .Llf_clrd
    movl    $0, (%rdi,%rcx,4)
    incl    %ecx
    jmp     .Llf_clr
.Llf_clrd:
    xorl    %r14d, %r14d            # best
    movl    $2, %r15d               # j
.Llf_outer:
    cmpl    %r12d, %r15d
    jge     .Llf_done
    movl    $1, %ebp                # i
.Llf_inner:
    cmpl    %r15d, %ebp
    jge     .Llf_onext
    movslq  %r15d, %rax
    movl    (%rbx,%rax,4), %eax
    movslq  %ebp, %rcx
    subl    (%rbx,%rcx,4), %eax     # target
    # 在 [0, i-1] 中二分
    xorl    %r8d, %r8d
    movl    %ebp, %r9d
    decl    %r9d
    movl    $-1, %r10d
.Llf_bs:
    cmpl    %r9d, %r8d
    jg      .Llf_bsd
    movl    %r8d, %r11d
    addl    %r9d, %r11d
    sarl    $1, %r11d
    movslq  %r11d, %rcx
    movl    (%rbx,%rcx,4), %edx
    cmpl    %eax, %edx
    jl      .Llf_bslo
    jg      .Llf_bshi
    movl    %r11d, %r10d
    jmp     .Llf_bsd
.Llf_bslo:
    leal    1(%r11), %r8d
    jmp     .Llf_bs
.Llf_bshi:
    leal    -1(%r11), %r9d
    jmp     .Llf_bs
.Llf_bsd:
    testl   %r10d, %r10d
    js      .Llf_noext
    # idx1 = k*n+i ; idx2 = i*n+j
    movl    %r10d, %eax
    imull   %r12d, %eax
    addl    %ebp, %eax
    movl    %ebp, %ecx
    imull   %r12d, %ecx
    addl    %r15d, %ecx
    leaq    dp(%rip), %rdi
    movslq  %eax, %rax
    movslq  %ecx, %rcx
    movl    (%rdi,%rax,4), %edx
    testl   %edx, %edx
    jz      .Llf_two
    incl    %edx
    jmp     .Llf_set
.Llf_two:
    movl    $3, %edx
.Llf_set:
    movl    %edx, (%rdi,%rcx,4)
    cmpl    $3, %edx
    jl      .Llf_noext
    cmpl    %r14d, %edx
    jle     .Llf_noext
    movl    %edx, %r14d
.Llf_noext:
    incl    %ebp
    jmp     .Llf_inner
.Llf_onext:
    incl    %r15d
    jmp     .Llf_outer
.Llf_done:
    movl    %r14d, %eax
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   lenLongestFibSubseq, .-lenLongestFibSubseq

    .bss
    .align  4
dp:
    .zero   4000000

    .section .note.GNU-stack,"",@progbits
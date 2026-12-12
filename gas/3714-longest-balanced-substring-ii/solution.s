# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3714. Longest Balanced Substring II
    # int longestBalanced(char* s)
    #
    .bss
    .balign 4
f4p:
    .zero 200005 * 4
f4s:
    .zero 200005 * 4
    .balign 8
h4k:
    .zero 524288 * 8
h4v:
    .zero 524288 * 4
    .text
    # ---- 在“排除字符 ex、只看 x 与 y 两种字符”的前提下求最长 cnt(x)==cnt(y) 子串 ----
    # rdi=s esi=n edx=ex ecx=x r8d=y  -> eax
scanpair:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12
    movl %esi, %r13d
    movl %edx, %r14d
    movl %ecx, %r15d
    movl %r8d, %ebx
    leaq f4s(%rip), %rdi
    movl %r13d, %ecx
    addl %r13d, %ecx
    incl %ecx
    movl $-1, %eax
    rep stosl
    xorl %r8d, %r8d
    xorl %r9d, %r9d
    xorl %r10d, %r10d
.Lscanpairseg:
    cmpl %r13d, %r8d
    jge .Lscanpairsd
    movslq %r8d, %rax
    movzbl (%r12,%rax,1), %edx
    cmpl %r14d, %edx
    jne .Lscanpairnewseg
    incl %r8d
    jmp .Lscanpairseg
.Lscanpairnewseg:
    incl %r9d
    xorl %r11d, %r11d
    leaq f4s(%rip), %rdi
    leaq f4p(%rip), %rsi
    movslq %r13d, %rdx
    movl %r9d, (%rdi,%rdx,4)
    movl %r8d, (%rsi,%rdx,4)
.Lscanpairloop:
    cmpl %r13d, %r8d
    jge .Lscanpairsd
    movslq %r8d, %rax
    movzbl (%r12,%rax,1), %edx
    cmpl %r14d, %edx
    je .Lscanpairseg
    incl %r8d
    cmpl %r15d, %edx
    jne .Lscanpairisy
    incl %r11d
    jmp .Lscanpairidx
.Lscanpairisy:
    decl %r11d
.Lscanpairidx:
    movl %r11d, %edx
    addl %r13d, %edx
    movslq %edx, %rdx
    leaq f4s(%rip), %rdi
    cmpl %r9d, (%rdi,%rdx,4)
    je .Lscanpairhit
    movl %r9d, (%rdi,%rdx,4)
    leaq f4p(%rip), %rsi
    movl %r8d, (%rsi,%rdx,4)
    jmp .Lscanpairloop
.Lscanpairhit:
    leaq f4p(%rip), %rsi
    movl (%rsi,%rdx,4), %eax
    movl %r8d, %ecx
    subl %eax, %ecx
    cmpl %r10d, %ecx
    jle .Lscanpairloop
    movl %ecx, %r10d
    jmp .Lscanpairloop
.Lscanpairsd:
    movl %r10d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .globl longestBalanced
longestBalanced:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $48, %rsp
    movq %rdi, %r12
    xorl %eax, %eax
.LlongestBalancedsl:
    cmpb $0, (%r12,%rax,1)
    je .LlongestBalancedsd
    incq %rax
    jmp .LlongestBalancedsl
.LlongestBalancedsd:
    movq %rax, %r13
    movq $0, (%rsp)
    testq %r13, %r13
    jz .LlongestBalancedfin
    # ---- 单一字符的最长连续段 ----
    xorl %r8d, %r8d
    xorl %r9d, %r9d
    xorl %r10d, %r10d
.LlongestBalancedrl:
    cmpq %r13, %r8
    jge .LlongestBalancedrld
    movzbl (%r12,%r8,1), %eax
    cmpl %r9d, %eax
    jne .LlongestBalancedrs
    incl %r10d
    jmp .LlongestBalancedrn
.LlongestBalancedrs:
    cmpl (%rsp), %r10d
    jle .LlongestBalancedrs2
    movl %r10d, (%rsp)
.LlongestBalancedrs2:
    movl %eax, %r9d
    movl $1, %r10d
.LlongestBalancedrn:
    incq %r8
    jmp .LlongestBalancedrl
.LlongestBalancedrld:
    cmpl (%rsp), %r10d
    jle .LlongestBalancedpair
    movl %r10d, (%rsp)
.LlongestBalancedpair:
    # 排除 c(99)，x=a(97) y=b(98)
    movq %r12, %rdi
    movl %r13d, %esi
    movl $99, %edx
    movl $97, %ecx
    movl $98, %r8d
    call scanpair
    cmpl (%rsp), %eax
    jle .LlongestBalancedp2
    movl %eax, (%rsp)
.LlongestBalancedp2:
    # 排除 b(98)，x=a(97) y=c(99)
    movq %r12, %rdi
    movl %r13d, %esi
    movl $98, %edx
    movl $97, %ecx
    movl $99, %r8d
    call scanpair
    cmpl (%rsp), %eax
    jle .LlongestBalancedp3
    movl %eax, (%rsp)
.LlongestBalancedp3:
    # 排除 a(97)，x=b(98) y=c(99)
    movq %r12, %rdi
    movl %r13d, %esi
    movl $97, %edx
    movl $98, %ecx
    movl $99, %r8d
    call scanpair
    cmpl (%rsp), %eax
    jle .LlongestBalancedtri
    movl %eax, (%rsp)
.LlongestBalancedtri:
    # ---- 三字符完全相等：哈希 (a-b, b-c) 的首次出现位置 ----
    leaq h4k(%rip), %rdi
    movq $-1, %rax
    movl $524288, %ecx
    rep stosq
    movl %r13d, %ebx
    addl %r13d, %ebx
    incl %ebx
    movslq %r13d, %rax
    imulq %rbx, %rax
    movslq %r13d, %rdx
    addq %rdx, %rax
    movq %rax, %rcx
    andq $524287, %rcx
    leaq h4k(%rip), %rdi
    movq %rax, (%rdi,%rcx,8)
    leaq h4v(%rip), %rsi
    movl $0, (%rsi,%rcx,4)
    xorl %r8d, %r8d
    xorl %r9d, %r9d
    xorl %r10d, %r10d
    xorq %r15, %r15
.LlongestBalancedtl:
    cmpq %r13, %r15
    jge .LlongestBalancedfin
    movzbl (%r12,%r15,1), %eax
    cmpb $97, %al
    jne .LlongestBalancedtb
    incl %r8d
    jmp .LlongestBalancedtu
.LlongestBalancedtb:
    cmpb $98, %al
    jne .LlongestBalancedtc
    incl %r9d
    jmp .LlongestBalancedtu
.LlongestBalancedtc:
    incl %r10d
.LlongestBalancedtu:
    incq %r15
    movl %r8d, %eax
    subl %r9d, %eax
    addl %r13d, %eax
    movslq %eax, %rax
    imulq %rbx, %rax
    movl %r9d, %edx
    subl %r10d, %edx
    addl %r13d, %edx
    movslq %edx, %rdx
    addq %rdx, %rax
    movq %rax, %rcx
    andq $524287, %rcx
.LlongestBalancedph:
    leaq h4k(%rip), %rdi
    movq (%rdi,%rcx,8), %rdx
    cmpq $-1, %rdx
    je .LlongestBalancedemp
    cmpq %rax, %rdx
    je .LlongestBalancedfnd
    incq %rcx
    andq $524287, %rcx
    jmp .LlongestBalancedph
.LlongestBalancedemp:
    movq %rax, (%rdi,%rcx,8)
    leaq h4v(%rip), %rsi
    movl %r15d, (%rsi,%rcx,4)
    jmp .LlongestBalancedtl
.LlongestBalancedfnd:
    leaq h4v(%rip), %rsi
    movl %r15d, %edx
    subl (%rsi,%rcx,4), %edx
    cmpl (%rsp), %edx
    jle .LlongestBalancedtl
    movl %edx, (%rsp)
    jmp .LlongestBalancedtl
.LlongestBalancedfin:
    movl (%rsp), %eax
    addq $48, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


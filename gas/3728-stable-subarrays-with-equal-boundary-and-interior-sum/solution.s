# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3728. Stable Subarrays With Equal Boundary and Interior Sum
    # long long countStableSubarrays(int* capacity, int capacitySize)
    #
    .bss
    .balign 8
pf8:
    .zero 100005 * 8
h1:
    .zero 262144 * 8
h2:
    .zero 262144 * 8
hc:
    .zero 262144 * 4
    .text
    # ---- 哈希插入：rdi = k1, rsi = k2 ----
hm_add:
    leaq h1(%rip), %r8
    leaq h2(%rip), %r9
    leaq hc(%rip), %r10
    movq %rdi, %rax
    imulq $1000003, %rax, %rax
    movq %rsi, %rcx
    imulq $1000033, %rcx, %rcx
    addq %rcx, %rax
    andq $262143, %rax
.Lhm_addpr:
    movq (%r8,%rax,8), %rcx
    movq $9223372036854775808, %rdx
    cmpq %rdx, %rcx
    je .Lhm_addins
    cmpq %rdi, %rcx
    jne .Lhm_addnx
    cmpq %rsi, (%r9,%rax,8)
    je .Lhm_addhit
.Lhm_addnx:
    incq %rax
    andq $262143, %rax
    jmp .Lhm_addpr
.Lhm_addins:
    movq %rdi, (%r8,%rax,8)
    movq %rsi, (%r9,%rax,8)
    movl $1, (%r10,%rax,4)
    ret
.Lhm_addhit:
    incl (%r10,%rax,4)
    ret
    # ---- 哈希查询：rdi = k1, rsi = k2 -> rax = 次数 ----
hm_get:
    leaq h1(%rip), %r8
    leaq h2(%rip), %r9
    leaq hc(%rip), %r10
    movq %rdi, %rax
    imulq $1000003, %rax, %rax
    movq %rsi, %rcx
    imulq $1000033, %rcx, %rcx
    addq %rcx, %rax
    andq $262143, %rax
.Lhm_getpr:
    movq (%r8,%rax,8), %rcx
    movq $9223372036854775808, %rdx
    cmpq %rdx, %rcx
    je .Lhm_getmiss
    cmpq %rdi, %rcx
    jne .Lhm_getnx
    cmpq %rsi, (%r9,%rax,8)
    je .Lhm_gethit
.Lhm_getnx:
    incq %rax
    andq $262143, %rax
    jmp .Lhm_getpr
.Lhm_gethit:
    movslq (%r10,%rax,4), %rax
    ret
.Lhm_getmiss:
    xorl %eax, %eax
    ret
    .globl countStableSubarrays
countStableSubarrays:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $16, %rsp
    movq %rdi, %r12
    movl %esi, %r13d
    leaq pf8(%rip), %rdi
    movq $0, (%rdi)
    xorl %ecx, %ecx
.LcountStableSubarrayspfp:
    cmpl %r13d, %ecx
    jge .LcountStableSubarrayspfpd
    movslq %ecx, %rax
    movslq (%r12,%rax,4), %rdx
    addq (%rdi,%rax,8), %rdx
    movq %rdx, 8(%rdi,%rax,8)
    incl %ecx
    jmp .LcountStableSubarrayspfp
.LcountStableSubarrayspfpd:
    leaq h1(%rip), %rdi
    movq $9223372036854775808, %rax
    movl $262144, %ecx
    rep stosq
    xorq %r15, %r15
    xorl %ebx, %ebx
.LcountStableSubarraysl:
    cmpl %r13d, %ebx
    jge .LcountStableSubarraysld
    cmpl $2, %ebx
    jl .LcountStableSubarraysq
    movl %ebx, %eax
    subl $2, %eax
    movslq %eax, %rax
    movslq (%r12,%rax,4), %rdi
    leaq pf8(%rip), %rsi
    movq 8(%rsi,%rax,8), %rsi
    call hm_add
.LcountStableSubarraysq:
    movslq %ebx, %rax
    movslq (%r12,%rax,4), %rdi
    leaq pf8(%rip), %rsi
    movq (%rsi,%rax,8), %rdx
    subq %rdi, %rdx
    movq %rdx, %rsi
    call hm_get
    addq %rax, %r15
    incl %ebx
    jmp .LcountStableSubarraysl
.LcountStableSubarraysld:
    movq %r15, %rax
    addq $16, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


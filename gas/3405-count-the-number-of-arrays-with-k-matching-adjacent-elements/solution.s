# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3405. Count the Number of Arrays with K Matching Adjacent Elements
    # int countGoodArrays(int n, int m, int k)
    # 从 n-1 个相邻位置中选出 k 个“相等”的位置：C(n-1, k)；
    # 第一项 m 种取值；其余 n-1-k 个位置都要求与前一项不同，各 m-1 种取值。
    # 答案 = C(n-1, k) * m * (m-1)^(n-1-k) mod 1e9+7，
    # 组合数用阶乘的乘法形式 + 费马小定理求逆元。
    #
    # System V AMD64 ABI: edi = n, esi = m, edx = k
    .text
    .globl countGoodArrays
countGoodArrays:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $16, %rsp
    movq $1000000007, %rbp
    movl %edi, %r12d  # n
    movl %esi, %r13d  # m
    movl %edx, %r14d  # k
    movq %r12, %r15
    decq %r15  # N = n - 1
    cmpq %r15, %r14
    jg .LcountGoodArrayszero
    movq $1, (%rsp)  # C = 1
    movq $1, %rbx
.LcountGoodArraysc_loop:
    cmpq %r14, %rbx
    jg .LcountGoodArraysc_done
    movq %r15, %rax
    subq %r14, %rax
    addq %rbx, %rax  # N - K + i
    xorl %edx, %edx
    divq %rbp
    movq %rdx, %r9
    movq (%rsp), %rax
    imulq %r9, %rax
    xorl %edx, %edx
    divq %rbp
    movq %rdx, (%rsp)
    movq %rbx, %rax  # inv(i)
    xorl %edx, %edx
    divq %rbp
    movq %rdx, %rax
    movq %rbp, %rcx
    subq $2, %rcx
    call cg_pow
    movq %rax, %r9
    movq (%rsp), %rax
    imulq %r9, %rax
    xorl %edx, %edx
    divq %rbp
    movq %rdx, (%rsp)
    incq %rbx
    jmp .LcountGoodArraysc_loop
.LcountGoodArraysc_done:
    movq (%rsp), %rax
    movq %r13, %r9
    imulq %r9, %rax
    xorl %edx, %edx
    divq %rbp
    movq %rdx, (%rsp)  # C * m
    movq %r13, %rax
    decq %rax  # m - 1
    xorl %edx, %edx
    divq %rbp
    movq %rdx, %rax
    movq %r15, %rcx
    subq %r14, %rcx  # N - K
    call cg_pow
    movq %rax, %r9
    movq (%rsp), %rax
    imulq %r9, %rax
    xorl %edx, %edx
    divq %rbp
    movq %rdx, %rax
    jmp .LcountGoodArraysout
.LcountGoodArrayszero:
    xorl %eax, %eax
.LcountGoodArraysout:
    addq $16, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    # rax = base，rcx = exp，rbp = 模数；返回 rax = base^exp mod p
cg_pow:
    movq $1, %r8  # result
    movq %rax, %r9  # base
    movq %rcx, %r10  # exp
.Lcg_powloop:
    testq %r10, %r10
    jz .Lcg_powdone
    testq $1, %r10
    jz .Lcg_powskip
    movq %r8, %rax
    imulq %r9, %rax
    xorl %edx, %edx
    divq %rbp
    movq %rdx, %r8
.Lcg_powskip:
    movq %r9, %rax
    imulq %r9, %rax
    xorl %edx, %edx
    divq %rbp
    movq %rdx, %r9
    shrq $1, %r10
    jmp .Lcg_powloop
.Lcg_powdone:
    movq %r8, %rax
    ret
    .section .note.GNU-stack,"",@progbits


# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1201. Ugly Number III
    # int nthUglyNumber(int n, int a, int b, int c)
    #
    # 二分答案 x：count(x) = x/a + x/b + x/c - x/lab - x/lac - x/lbc + x/labc
    # 其中 lab = lcm(a,b) 等。count 单调不减，找最小的 x 使 count(x) >= n。
    # labc 可能溢出 64 位，溢出时该项按 0 计。
    .bss
    .balign 8
nu_a:
    .zero 1 * 8
nu_b:
    .zero 1 * 8
nu_c:
    .zero 1 * 8
nu_lab:
    .zero 1 * 8
nu_lac:
    .zero 1 * 8
nu_lbc:
    .zero 1 * 8
nu_labc:
    .zero 1 * 8
nu_flag:
    .zero 1 * 1
    .text
    # rdi, rsi -> rax = gcd(rdi, rsi)
gcd64:
    movq %rdi, %rax
    movq %rsi, %rcx
.Lgcd64loop:
    testq %rcx, %rcx
    jz .Lgcd64done
    xorl %edx, %edx
    divq %rcx
    movq %rcx, %rax
    movq %rdx, %rcx
    jmp .Lgcd64loop
.Lgcd64done:
    ret
    # rdi = a, rsi = b -> rax = a/g*b（a,b <= 1e9 不会溢出），rdx = 溢出标记
lcm64:
    pushq %rbx
    pushq %r12
    movq %rdi, %rbx
    movq %rsi, %r12
    call gcd64
    movq %rax, %rcx
    movq %rbx, %rax
    xorl %edx, %edx
    divq %rcx
    mulq %r12
    popq %r12
    popq %rbx
    ret
    # rdi = x -> rax = count(x)
count64:
    pushq %rbx
    xorl %ebx, %ebx
    movq %rdi, %rax
    xorl %edx, %edx
    divq nu_a(%rip)
    addq %rax, %rbx
    movq %rdi, %rax
    xorl %edx, %edx
    divq nu_b(%rip)
    addq %rax, %rbx
    movq %rdi, %rax
    xorl %edx, %edx
    divq nu_c(%rip)
    addq %rax, %rbx
    movq %rdi, %rax
    xorl %edx, %edx
    divq nu_lab(%rip)
    subq %rax, %rbx
    movq %rdi, %rax
    xorl %edx, %edx
    divq nu_lac(%rip)
    subq %rax, %rbx
    movq %rdi, %rax
    xorl %edx, %edx
    divq nu_lbc(%rip)
    subq %rax, %rbx
    cmpb $0, nu_flag(%rip)
    je .Lcount64done
    movq %rdi, %rax
    xorl %edx, %edx
    divq nu_labc(%rip)
    addq %rax, %rbx
.Lcount64done:
    movq %rbx, %rax
    popq %rbx
    ret
    .globl nthUglyNumber
nthUglyNumber:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movl %edi, %r12d  # n
    movl %esi, %r13d  # a
    movl %edx, %r14d  # b
    movl %ecx, %r15d  # c
    movq %r13, nu_a(%rip)
    movq %r14, nu_b(%rip)
    movq %r15, nu_c(%rip)
    movq %r13, %rdi
    movq %r14, %rsi
    call lcm64
    movq %rax, nu_lab(%rip)
    movq %r13, %rdi
    movq %r15, %rsi
    call lcm64
    movq %rax, nu_lac(%rip)
    movq %r14, %rdi
    movq %r15, %rsi
    call lcm64
    movq %rax, nu_lbc(%rip)
    movb $0, nu_flag(%rip)
    movq nu_lab(%rip), %rdi
    movq %r15, %rsi
    call lcm64
    testq %rdx, %rdx
    jnz .LnthUglyNumberovf
    movq %rax, nu_labc(%rip)
    movb $1, nu_flag(%rip)
.LnthUglyNumberovf:
    # hi = min(a, b, c) * n
    movq %r13, %rax
    cmpq %r14, %rax
    jle .LnthUglyNumberm1
    movq %r14, %rax
.LnthUglyNumberm1:
    cmpq %r15, %rax
    jle .LnthUglyNumberm2
    movq %r15, %rax
.LnthUglyNumberm2:
    imulq %r12, %rax
    movq %rax, %rbp  # hi
    movl $1, %ebx  # lo
.LnthUglyNumberbs:
    cmpq %rbp, %rbx
    jge .LnthUglyNumberbsd
    leaq (%rbx,%rbp,1), %rdi
    shrq $1, %rdi
    call count64
    cmpq %r12, %rax
    jl .LnthUglyNumberloUp
    movq %rdi, %rbp  # hi = mid
    jmp .LnthUglyNumberbs
.LnthUglyNumberloUp:
    leaq 1(%rdi), %rbx  # lo = mid + 1
    jmp .LnthUglyNumberbs
.LnthUglyNumberbsd:
    movq %rbx, %rax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


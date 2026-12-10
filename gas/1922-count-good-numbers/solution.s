# LeetCode 1922. Count Good Numbers
# int countGoodNumbers(long long n)
# 下标从 0 开始：偶数位有 5 种选择，奇数位有 4 种选择。
# 答案 = 5^ceil(n/2) * 4^floor(n/2) mod (1e9 + 7)，用快速幂计算。
#
# System V AMD64 ABI: rdi = n, 返回值 eax

    .text
    .globl  countGoodNumbers
    .type   countGoodNumbers, @function
countGoodNumbers:
    pushq   %rbx
    pushq   %r12

    movq    %rdi, %rbx              # n
    leaq    1(%rbx), %rax
    shrq    $1, %rax                # 偶数位个数 = (n + 1) / 2
    movq    %rax, %rsi
    movl    $5, %edi
    call    .Lmodpow
    movq    %rax, %r12              # 5^(偶数位个数)

    movq    %rbx, %rsi
    shrq    $1, %rsi                # 奇数位个数 = n / 2
    movl    $4, %edi
    call    .Lmodpow

    imulq   %r12, %rax
    xorl    %edx, %edx
    movq    $1000000007, %rcx
    divq    %rcx
    movq    %rdx, %rax

    popq    %r12
    popq    %rbx
    ret
    .size   countGoodNumbers, .-countGoodNumbers

# long long modpow(long long base, long long exp)
# rdi = base, rsi = exp, 返回值 rax = base^exp mod 1e9+7
.Lmodpow:
    movq    $1, %r8                 # result
    movq    $1000000007, %r9        # modulus
    movq    %rdi, %rcx              # base
    movq    %rsi, %r10              # exp
.Lmp_loop:
    testq   %r10, %r10
    jz      .Lmp_done
    testb   $1, %r10b
    jz      .Lmp_skip_mul
    movq    %r8, %rax
    imulq   %rcx, %rax
    xorl    %edx, %edx
    divq    %r9
    movq    %rdx, %r8
.Lmp_skip_mul:
    movq    %rcx, %rax
    imulq   %rcx, %rax
    xorl    %edx, %edx
    divq    %r9
    movq    %rdx, %rcx
    shrq    $1, %r10
    jmp     .Lmp_loop
.Lmp_done:
    movq    %r8, %rax
    ret

    .section .note.GNU-stack,"",@progbits
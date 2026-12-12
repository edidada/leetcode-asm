# LeetCode 4126. Count Valid K-Distance Strings
# int countValidStrings(int n, int k)
#
# 按模 k 的余数把下标分成若干条链，链内相邻字符必须不同：
# 每条链首字符 26 种选择，链上其余位置各 25 种选择。
# 链的数量是 min(n, k)，除链首以外的字符数是 n - min(n, k)。
# 答案 = 26^min(n,k) * 25^(n-min(n,k)) mod 1e9+7。
#
# System V AMD64 ABI: edi = n, esi = k
# GAS (AT&T syntax)

    .text

# 取模乘法：rax = (rdi * rsi) % 1000000007
.Las_mulmod:
    movq    %rdi, %rax
    imulq   %rsi, %rax
    xorl    %edx, %edx
    movl    $1000000007, %ecx
    divq    %rcx
    movq    %rdx, %rax
    ret

# 快速幂：rax = base^exp % 1000000007，rdi = base，rsi = exp
.Las_powmod:
    pushq   %rbx
    pushq   %r12
    movq    %rdi, %rbx              # base
    movq    %rsi, %r12              # exp
    movq    $1, %r8                 # result
.Las_pow_loop:
    testq   %r12, %r12
    jz      .Las_pow_done
    testq   $1, %r12
    jz      .Las_pow_square
    movq    %r8, %rdi
    movq    %rbx, %rsi
    call    .Las_mulmod
    movq    %rax, %r8
.Las_pow_square:
    movq    %rbx, %rdi
    movq    %rbx, %rsi
    call    .Las_mulmod
    movq    %rax, %rbx
    shrq    $1, %r12
    jmp     .Las_pow_loop
.Las_pow_done:
    movq    %r8, %rax
    popq    %r12
    popq    %rbx
    ret

    .globl  countValidStrings
    .type   countValidStrings, @function
countValidStrings:
    pushq   %rbx
    pushq   %r12
    pushq   %r13

    movl    %edi, %r12d             # n
    movl    %esi, %r13d             # k
    movl    %r12d, %ebx             # m = min(n, k)
    cmpl    %r13d, %ebx
    jle     .Las_have_m
    movl    %r13d, %ebx
.Las_have_m:
    movl    $26, %edi
    movl    %ebx, %esi
    call    .Las_powmod
    movq    %rax, %r13              # 26^m

    movl    $25, %edi
    movl    %r12d, %esi
    subl    %ebx, %esi              # n - m
    call    .Las_powmod             # rax = 25^(n-m)

    movq    %r13, %rdi
    movq    %rax, %rsi
    call    .Las_mulmod

    popq    %r13
    popq    %r12
    popq    %rbx
    ret

    .section .note.GNU-stack,"",@progbits

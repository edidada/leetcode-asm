# LeetCode 2320. Count Number of Ways to Place Houses
# int countHousePlacements(int n)
# 街道两侧互相独立。一侧长度为 n 的放置方案数等于
#   f(n) = f(n-1) + f(n-2),  f(1) = 2, f(2) = 3
# 即 Fib(n+2)。两侧方案数相乘：answer = f(n) * f(n) mod 1e9+7。
#
# System V AMD64 ABI: edi = n, 返回值 eax

    .text
    .globl  countHousePlacements
    .type   countHousePlacements, @function
countHousePlacements:
    movl    $1000000007, %r8d
    movq    $1, %rax                # a = Fib(1)
    movq    $1, %rcx                # b = Fib(2)
    xorl    %edx, %edx              # i = 0
.Lchp_loop:
    cmpl    %edi, %edx
    jge     .Lchp_square
    movq    %rax, %r9
    addq    %rcx, %r9               # a + b
    cmpq    %r8, %r9
    jb      .Lchp_mod_done
    subq    %r8, %r9
.Lchp_mod_done:
    movq    %rcx, %rax
    movq    %r9, %rcx
    incl    %edx
    jmp     .Lchp_loop

.Lchp_square:
    movq    %rcx, %rax              # 一侧方案数
    imulq   %rcx, %rax
    xorl    %edx, %edx
    divq    %r8
    movq    %rdx, %rax              # 余数
    ret
    .size   countHousePlacements, .-countHousePlacements

    .section .note.GNU-stack,"",@progbits
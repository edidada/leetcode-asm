# LeetCode 1545. Find Kth Bit in Nth Binary String
# char findKthBit(int n, int k)
# S(n) = S(n-1) + '1' + reverse(invert(S(n-1)))。不断把 k 映射到左半部分或
# 翻转后的右半部分，同时记录是否处于反转状态，迭代到 n == 1。
#
# System V AMD64 ABI: edi = n, esi = k

    .text
    .globl  findKthBit
    .type   findKthBit, @function
findKthBit:
    xorl    %r8d, %r8d              # 反转标记
.Lkb_loop:
    cmpl    $1, %edi
    jle     .Lkb_base
    movl    %edi, %ecx
    decl    %ecx
    movl    $1, %r9d
    shll    %cl, %r9d               # mid = 2^(n-1)
    leal    -1(%r9,%r9), %r10d      # len = 2^n - 1
    cmpl    %r9d, %esi
    je      .Lkb_middle
    jl      .Lkb_first_half
    movl    %r10d, %eax
    subl    %esi, %eax
    incl    %eax                    # k' = len - k + 1
    movl    %eax, %esi
    xorl    $1, %r8d                # 右半部分需要反转
    decl    %edi
    jmp     .Lkb_loop
.Lkb_first_half:
    decl    %edi
    jmp     .Lkb_loop

.Lkb_middle:
    movl    $49, %eax               # '1'
    testl   %r8d, %r8d
    jz      .Lkb_ret
    movl    $48, %eax               # '0'
    jmp     .Lkb_ret

.Lkb_base:
    movl    $48, %eax               # '0'
    testl   %r8d, %r8d
    jz      .Lkb_ret
    movl    $49, %eax               # '1'
.Lkb_ret:
    ret
    .size   findKthBit, .-findKthBit

    .section .note.GNU-stack,"",@progbits
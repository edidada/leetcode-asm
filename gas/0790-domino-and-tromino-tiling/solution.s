# LeetCode 790. Domino and Tromino Tiling
# int numTilings(int n)
#
# dp[0]=1, dp[1]=1, dp[2]=2, dp[i]=2*dp[i-1]+dp[i-3]，取模 1e9+7。
#
# System V AMD64 ABI: edi = n, 返回值 eax

    .text
    .globl  numTilings
    .type   numTilings, @function
numTilings:
    cmpl    $0, %edi
    jne     .Lnt_n1
    movl    $1, %eax
    ret
.Lnt_n1:
    cmpl    $1, %edi
    jne     .Lnt_n2
    movl    $1, %eax
    ret
.Lnt_n2:
    cmpl    $2, %edi
    jne     .Lnt_big
    movl    $2, %eax
    ret
.Lnt_big:
    movl    $1, %r8d                # dp[i-3]
    movl    $1, %r9d                # dp[i-2]
    movl    $2, %r10d               # dp[i-1]
    movl    $3, %r11d               # i
.Lnt_l:
    cmpl    %edi, %r11d
    jg      .Lnt_done
    movl    %r10d, %eax
    addl    %r10d, %eax
    addl    %r8d, %eax
    xorl    %edx, %edx
    movl    $1000000007, %ecx
    divl    %ecx
    movl    %edx, %eax
    movl    %r9d, %r8d
    movl    %r10d, %r9d
    movl    %eax, %r10d
    incl    %r11d
    jmp     .Lnt_l
.Lnt_done:
    movl    %r10d, %eax
    ret
    .size   numTilings, .-numTilings

    .section .note.GNU-stack,"",@progbits

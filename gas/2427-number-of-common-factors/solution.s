# LeetCode 2427. Number of Common Factors
# int commonFactors(int a, int b)
# 公因数一定是 gcd(a, b) 的因数，先求 gcd 再枚举其因数个数。
#
# System V AMD64 ABI: edi = a, esi = b, 返回值 eax

    .text
    .globl  commonFactors
    .type   commonFactors, @function
commonFactors:
    movl    %edi, %eax
    movl    %esi, %ecx
.Lcf_gcd:
    testl   %ecx, %ecx
    jz      .Lcf_gcd_done
    xorl    %edx, %edx
    divl    %ecx                    # eax = eax / ecx, edx = 余数
    movl    %ecx, %eax
    movl    %edx, %ecx
    jmp     .Lcf_gcd

.Lcf_gcd_done:
    movl    %eax, %r10d             # gcd
    xorl    %r8d, %r8d              # factor count
    movl    $1, %ecx
.Lcf_loop:
    cmpl    %r10d, %ecx
    jg      .Lcf_done
    movl    %r10d, %eax
    xorl    %edx, %edx
    divl    %ecx
    testl   %edx, %edx
    jnz     .Lcf_next
    incl    %r8d
.Lcf_next:
    incl    %ecx
    jmp     .Lcf_loop

.Lcf_done:
    movl    %r8d, %eax
    ret
    .size   commonFactors, .-commonFactors

    .section .note.GNU-stack,"",@progbits
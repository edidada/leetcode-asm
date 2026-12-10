# LeetCode 264. Ugly Number II
# int nthUglyNumber(int n)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = n, 返回值 eax
# 三指针 DP：dp[i] = min(dp[p2]*2, dp[p3]*3, dp[p5]*5)

    .text
    .globl  nthUglyNumber
    .type   nthUglyNumber, @function
nthUglyNumber:
    leaq    ug_dp(%rip), %r8
    movl    $1, (%r8)
    xorl    %r9d, %r9d              # p2
    xorl    %r10d, %r10d            # p3
    xorl    %r11d, %r11d            # p5
    movl    $1, %ecx
.Lug2_loop:
    cmpl    %edi, %ecx
    jge     .Lug2_done
    movl    (%r8,%r9,4), %eax
    shll    $1, %eax                # *2
    movl    (%r8,%r10,4), %edx
    movl    %edx, %esi
    addl    %edx, %esi
    addl    %edx, %esi              # *3
    cmpl    %eax, %esi
    jge     .Lug2_m1
    movl    %esi, %eax
.Lug2_m1:
    movl    (%r8,%r11,4), %edx
    movl    %edx, %esi
    shll    $2, %esi
    addl    %edx, %esi              # *5
    cmpl    %eax, %esi
    jge     .Lug2_m2
    movl    %esi, %eax
.Lug2_m2:
    movl    %eax, (%r8,%rcx,4)
    movl    (%r8,%r9,4), %edx
    shll    $1, %edx
    cmpl    %eax, %edx
    jne     .Lug2_adv3
    incl    %r9d
.Lug2_adv3:
    movl    (%r8,%r10,4), %edx
    movl    %edx, %esi
    addl    %edx, %esi
    addl    %edx, %esi
    cmpl    %eax, %esi
    jne     .Lug2_adv5
    incl    %r10d
.Lug2_adv5:
    movl    (%r8,%r11,4), %edx
    movl    %edx, %esi
    shll    $2, %esi
    addl    %edx, %esi
    cmpl    %eax, %esi
    jne     .Lug2_next
    incl    %r11d
.Lug2_next:
    incl    %ecx
    jmp     .Lug2_loop
.Lug2_done:
    movl    %edi, %eax
    decl    %eax
    movl    (%r8,%rax,4), %eax
    ret
    .size   nthUglyNumber, .-nthUglyNumber

    .bss
    .align  8
ug_dp:
    .zero   8000

    .section .note.GNU-stack,"",@progbits
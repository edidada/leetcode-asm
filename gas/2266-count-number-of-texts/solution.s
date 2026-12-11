# LeetCode 2266. Count Number of Texts
# int countNumberOfTexts(char *pressedKeys)
# 动态规划。dp[i] 表示前 i 次按键对应的文本数。
# 若末尾连续相同字符，则可以按 1、2、3 个一组；
# 对 '7' 和 '9' 还可以按 4 个一组。
#
# dp[i] = dp[i-1] + (相同2个)dp[i-2] + (相同3个)dp[i-3]
#         + (相同4个且末位是 7 或 9)dp[i-4]
# 每次加法后对 1000000007 取模。
#
# System V AMD64 ABI: rdi = pressedKeys, 返回值 eax

    .text
    .globl  countNumberOfTexts
    .type   countNumberOfTexts, @function
countNumberOfTexts:
    xorl    %ecx, %ecx
.Lcnt_len:
    cmpb    $0, (%rdi,%rcx)
    je      .Lcnt_len_done
    incl    %ecx
    jmp     .Lcnt_len

.Lcnt_len_done:
    testl   %ecx, %ecx
    jz      .Lcnt_zero

    leaq    texts_dp(%rip), %r8
    movl    $1, (%r8)               # dp[0] = 1
    movl    $1, %r9d                # i = 1

.Lcnt_loop:
    cmpl    %ecx, %r9d
    jg      .Lcnt_done
    movl    -4(%r8,%r9,4), %eax     # dp[i-1]

    cmpl    $2, %r9d
    jl      .Lcnt_chk3
    movzbl  -1(%rdi,%r9), %edx
    cmpb    -2(%rdi,%r9), %dl
    jne     .Lcnt_chk3
    addl    -8(%r8,%r9,4), %eax
    cmpl    $1000000007, %eax
    jb      .Lcnt_chk3
    subl    $1000000007, %eax

.Lcnt_chk3:
    cmpl    $3, %r9d
    jl      .Lcnt_chk4
    movzbl  -1(%rdi,%r9), %edx
    cmpb    -2(%rdi,%r9), %dl
    jne     .Lcnt_chk4
    cmpb    -3(%rdi,%r9), %dl
    jne     .Lcnt_chk4
    addl    -12(%r8,%r9,4), %eax
    cmpl    $1000000007, %eax
    jb      .Lcnt_chk4
    subl    $1000000007, %eax

.Lcnt_chk4:
    cmpl    $4, %r9d
    jl      .Lcnt_store
    movzbl  -1(%rdi,%r9), %edx
    cmpb    -2(%rdi,%r9), %dl
    jne     .Lcnt_store
    cmpb    -3(%rdi,%r9), %dl
    jne     .Lcnt_store
    cmpb    -4(%rdi,%r9), %dl
    jne     .Lcnt_store
    cmpb    $55, %dl                # '7'
    je      .Lcnt_add4
    cmpb    $57, %dl                # '9'
    jne     .Lcnt_store
.Lcnt_add4:
    addl    -16(%r8,%r9,4), %eax
    cmpl    $1000000007, %eax
    jb      .Lcnt_store
    subl    $1000000007, %eax

.Lcnt_store:
    movl    %eax, (%r8,%r9,4)
    incl    %r9d
    jmp     .Lcnt_loop

.Lcnt_done:
    movl    (%r8,%rcx,4), %eax
    ret

.Lcnt_zero:
    xorl    %eax, %eax
    ret
    .size   countNumberOfTexts, .-countNumberOfTexts

    .bss
    .align  4
texts_dp:
    .zero   400004

    .section .note.GNU-stack,"",@progbits
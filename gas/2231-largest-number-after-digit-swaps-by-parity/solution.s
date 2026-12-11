# LeetCode 2231. Largest Number After Digit Swaps by Parity
# int largestInteger(int num)
# 同奇偶性的数字可以互换位置。把所有数字按低位到高位存到栈上，
# 然后对每种奇偶性做选择排序（低位在前时升序，等价于高位在前时降序），
# 最后重新组合成整数。
#
# System V AMD64 ABI: edi = num, 返回值 eax

    .text
    .globl  largestInteger
    .type   largestInteger, @function
largestInteger:
    subq    $48, %rsp
    movl    %edi, %eax
    xorl    %ecx, %ecx              # 位数
    movl    $10, %r8d
.Lli_extract:
    xorl    %edx, %edx
    divl    %r8d
    movl    %edx, (%rsp,%rcx,4)
    incl    %ecx
    testl   %eax, %eax
    jnz     .Lli_extract

    xorl    %r9d, %r9d              # i
.Lli_outer:
    cmpl    %ecx, %r9d
    jge     .Lli_build
    leal    1(%r9), %r10d           # j
    movl    %r9d, %r11d             # 同奇偶性中的最小值下标
.Lli_inner:
    cmpl    %ecx, %r10d
    jge     .Lli_swap
    movl    (%rsp,%r10,4), %eax
    movl    (%rsp,%r9,4), %edx
    xorl    %edx, %eax
    testl   $1, %eax                # 奇偶性不同则跳过
    jnz     .Lli_skip
    movl    (%rsp,%r10,4), %eax
    cmpl    (%rsp,%r11,4), %eax
    jge     .Lli_skip
    movl    %r10d, %r11d
.Lli_skip:
    incl    %r10d
    jmp     .Lli_inner

.Lli_swap:
    cmpl    %r9d, %r11d
    je      .Lli_next_i
    movl    (%rsp,%r11,4), %eax
    movl    (%rsp,%r9,4), %edx
    movl    %edx, (%rsp,%r11,4)
    movl    %eax, (%rsp,%r9,4)
.Lli_next_i:
    incl    %r9d
    jmp     .Lli_outer

.Lli_build:
    xorl    %eax, %eax
    leal    -1(%rcx), %r9d
.Lli_build_loop:
    testl   %r9d, %r9d
    js      .Lli_done
    imull   $10, %eax
    addl    (%rsp,%r9,4), %eax
    decl    %r9d
    jmp     .Lli_build_loop

.Lli_done:
    addq    $48, %rsp
    ret
    .size   largestInteger, .-largestInteger

    .section .note.GNU-stack,"",@progbits
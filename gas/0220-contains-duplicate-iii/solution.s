# LeetCode 220. Contains Duplicate III
# bool containsNearbyAlmostDuplicate(int *nums, int numsSize, int indexDiff, int valueDiff)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 暴力滑窗：对每个 i 只与 i+1..i+indexDiff 比较，差值用 64 位计算绝对值。

    .text
    .globl  containsNearbyAlmostDuplicate
    .type   containsNearbyAlmostDuplicate, @function
containsNearbyAlmostDuplicate:
    movslq  %ecx, %r11
    xorl    %r8d, %r8d
.Lcd_oi:
    cmpl    %esi, %r8d
    jge     .Lcd_no
    movl    %r8d, %r10d
    addl    %edx, %r10d
    cmpl    %esi, %r10d
    jl      .Lcd_lmt
    leal    -1(%rsi), %r10d
.Lcd_lmt:
    leal    1(%r8), %r9d
.Lcd_oj:
    cmpl    %r10d, %r9d
    jg      .Lcd_oin
    movslq  (%rdi,%r8,4), %rax
    movslq  (%rdi,%r9,4), %rcx
    subq    %rcx, %rax
    jns     .Lcd_ab
    negq    %rax
.Lcd_ab:
    cmpq    %r11, %rax
    jle     .Lcd_yes
    incl    %r9d
    jmp     .Lcd_oj
.Lcd_oin:
    incl    %r8d
    jmp     .Lcd_oi
.Lcd_yes:
    movl    $1, %eax
    ret
.Lcd_no:
    xorl    %eax, %eax
    ret
    .size   containsNearbyAlmostDuplicate, .-containsNearbyAlmostDuplicate

    .section .note.GNU-stack,"",@progbits
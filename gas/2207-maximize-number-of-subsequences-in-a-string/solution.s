# LeetCode 2207. Maximize Number of Subsequences in a String
# long long maximumSubsequenceCount(char *text, char *pattern)
# 先统计 text 中已有的 pattern 子序列数；插入一个字符只有两种最优选择：
# 在开头插入 pattern[0]（新增 count(pattern[1]) 个）或在末尾插入
# pattern[1]（新增 count(pattern[0]) 个）。若两个字符相同则答案为 C(c+1, 2)。
#
# System V AMD64 ABI: rdi = text, rsi = pattern, 返回值 rax

    .text
    .globl  maximumSubsequenceCount
    .type   maximumSubsequenceCount, @function
maximumSubsequenceCount:
    movzbl  (%rsi), %eax            # pattern[0]
    movzbl  1(%rsi), %edx           # pattern[1]
    cmpb    %dl, %al
    je      .Lmsc_same

    xorl    %r8d, %r8d              # 已见 pattern[0] 的个数
    xorl    %r9d, %r9d              # 子序列总数
    xorl    %r10d, %r10d            # pattern[1] 的个数
    movq    %rdi, %rcx
.Lmsc_scan:
    movzbl  (%rcx), %r11d
    testb   %r11b, %r11b
    jz      .Lmsc_scanned
    cmpb    %al, %r11b
    jne     .Lmsc_not_first
    incl    %r8d
    jmp     .Lmsc_next
.Lmsc_not_first:
    cmpb    %dl, %r11b
    jne     .Lmsc_next
    addq    %r8, %r9
    incl    %r10d
.Lmsc_next:
    incq    %rcx
    jmp     .Lmsc_scan

.Lmsc_scanned:
    movl    %r8d, %eax
    cmpl    %r10d, %eax
    cmovll  %r10d, %eax
    addq    %r9, %rax
    ret

.Lmsc_same:
    xorl    %ecx, %ecx
    movq    %rdi, %rdx
.Lmsc_scan_same:
    movzbl  (%rdx), %r8d
    testb   %r8b, %r8b
    jz      .Lmsc_same_done
    cmpb    %al, %r8b
    jne     .Lmsc_same_next
    incl    %ecx
.Lmsc_same_next:
    incq    %rdx
    jmp     .Lmsc_scan_same
.Lmsc_same_done:
    movslq  %ecx, %rax
    leaq    1(%rax), %rcx
    imulq   %rcx, %rax
    shrq    $1, %rax                # c * (c + 1) / 2
    ret
    .size   maximumSubsequenceCount, .-maximumSubsequenceCount

    .section .note.GNU-stack,"",@progbits
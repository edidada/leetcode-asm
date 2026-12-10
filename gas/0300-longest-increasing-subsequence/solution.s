# LeetCode 300. Longest Increasing Subsequence
# int lengthOfLIS(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = n
# 贪心 + 二分维护 tails：tails[i] 为长度 i+1 的上升子序列最小末尾

    .text
    .globl  lengthOfLIS
    .type   lengthOfLIS, @function
lengthOfLIS:
    leaq    li_tails(%rip), %r8
    xorl    %r9d, %r9d              # tails 长度
    xorl    %ecx, %ecx
.Lli_loop:
    cmpl    %esi, %ecx
    jge     .Lli_done
    movl    (%rdi,%rcx,4), %edx
    xorl    %r10d, %r10d            # lo
    movl    %r9d, %r11d             # hi
.Lli_search:
    cmpl    %r11d, %r10d
    jge     .Lli_place
    movl    %r10d, %eax
    addl    %r11d, %eax
    shrl    $1, %eax
    cmpl    %edx, (%r8,%rax,4)      # tails[mid] >= x 则向左
    jge     .Lli_shrink
    movl    %eax, %r10d
    incl    %r10d
    jmp     .Lli_search
.Lli_shrink:
    movl    %eax, %r11d
    jmp     .Lli_search
.Lli_place:
    movl    %edx, (%r8,%r10,4)
    cmpl    %r9d, %r10d
    jne     .Lli_next
    incl    %r9d                    # 扩展了最长长度
.Lli_next:
    incl    %ecx
    jmp     .Lli_loop
.Lli_done:
    movl    %r9d, %eax
    ret
    .size   lengthOfLIS, .-lengthOfLIS

    .bss
    .align  8
li_tails:
    .zero   10004

    .section .note.GNU-stack,"",@progbits
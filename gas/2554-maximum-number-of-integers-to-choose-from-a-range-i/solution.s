# LeetCode 2554. Maximum Number of Integers to Choose From a Range I
# int maxCount(int *banned, int bannedSize, int n, int maxSum)
# 用布尔数组标记 [1, n] 中被禁止的数，然后从 1 到 n 贪心选取：
# 只要加入后总和不超过 maxSum 就选，否则停止。
#
# System V AMD64 ABI: rdi = banned, esi = bannedSize, edx = n,
#                     ecx = maxSum, 返回值 eax

    .text
    .globl  maxCount
    .type   maxCount, @function
maxCount:
    movl    %edx, %edx              # n 零扩展
    leaq    bc_ban(%rip), %r8
    xorl    %eax, %eax
    leal    1(%rdx), %r9d
.Lbc_zero:
    cmpl    %r9d, %eax
    jge     .Lbc_zero_done
    movb    $0, (%r8,%rax)
    incl    %eax
    jmp     .Lbc_zero
.Lbc_zero_done:
    xorl    %eax, %eax
.Lbc_mark:
    cmpl    %esi, %eax
    jge     .Lbc_mark_done
    movl    (%rdi,%rax,4), %r9d
    cmpl    $1, %r9d
    jl      .Lbc_mark_next
    cmpl    %edx, %r9d
    jg      .Lbc_mark_next
    movb    $1, (%r8,%r9)
.Lbc_mark_next:
    incl    %eax
    jmp     .Lbc_mark
.Lbc_mark_done:
    xorl    %r10d, %r10d            # 当前总和
    xorl    %r11d, %r11d            # 选取个数
    movl    $1, %eax
.Lbc_pick:
    cmpl    %edx, %eax
    jg      .Lbc_pick_done
    cmpb    $0, (%r8,%rax)
    jne     .Lbc_pick_next
    movl    %r10d, %r9d
    addl    %eax, %r9d
    cmpl    %ecx, %r9d
    jg      .Lbc_pick_done
    movl    %r9d, %r10d
    incl    %r11d
.Lbc_pick_next:
    incl    %eax
    jmp     .Lbc_pick
.Lbc_pick_done:
    movl    %r11d, %eax
    ret
    .size   maxCount, .-maxCount

    .bss
    .align  1
bc_ban:
    .zero   10005

    .section .note.GNU-stack,"",@progbits
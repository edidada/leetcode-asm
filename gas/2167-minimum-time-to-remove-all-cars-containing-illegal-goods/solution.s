# LeetCode 2167. Minimum Time to Remove All Cars Containing Illegal Goods
# int minimumTime(char *s)
# 最优策略是前缀的 1 从左侧清除、后缀的 1 从右侧清除。
# 枚举相邻两个 1 之间的分割点，代价 = (前一个 1 的位置 + 1) + (n - 当前 1 的位置)。
#
# System V AMD64 ABI: rdi = s

    .text
    .globl  minimumTime
    .type   minimumTime, @function
minimumTime:
    xorl    %ecx, %ecx              # n
.Lmt_len:
    cmpb    $0, (%rdi,%rcx)
    je      .Lmt_len_done
    incl    %ecx
    jmp     .Lmt_len
.Lmt_len_done:
    movl    %ecx, %esi              # n

    movl    $-1, %r8d               # 第一个 1
    movl    $-1, %r9d               # 最后一个 1
    xorl    %ecx, %ecx
.Lmt_scan:
    cmpl    %esi, %ecx
    jge     .Lmt_bounds
    cmpb    $49, (%rdi,%rcx)        # '1'
    jne     .Lmt_scan_next
    cmpl    $-1, %r8d
    jne     .Lmt_not_first
    movl    %ecx, %r8d
.Lmt_not_first:
    movl    %ecx, %r9d
.Lmt_scan_next:
    incl    %ecx
    jmp     .Lmt_scan

.Lmt_bounds:
    cmpl    $-1, %r8d
    je      .Lmt_zero
    # 全部从左侧或全部从右侧
    leal    1(%r9), %eax
    movl    %eax, %r11d
    movl    %esi, %eax
    subl    %r8d, %eax
    cmpl    %r11d, %eax
    cmovl   %eax, %r11d

    # 枚举相邻 1 之间的分割点
    movl    %r8d, %r10d             # prev
    leal    1(%r8), %ecx
.Lmt_split_loop:
    cmpl    %esi, %ecx
    jge     .Lmt_done
    cmpb    $49, (%rdi,%rcx)
    jne     .Lmt_split_next
    leal    1(%r10), %eax
    movl    %esi, %edx
    subl    %ecx, %edx
    addl    %edx, %eax
    cmpl    %r11d, %eax
    cmovl   %eax, %r11d
    movl    %ecx, %r10d
.Lmt_split_next:
    incl    %ecx
    jmp     .Lmt_split_loop

.Lmt_done:
    movl    %r11d, %eax
    ret

.Lmt_zero:
    xorl    %eax, %eax
    ret
    .size   minimumTime, .-minimumTime

    .section .note.GNU-stack,"",@progbits
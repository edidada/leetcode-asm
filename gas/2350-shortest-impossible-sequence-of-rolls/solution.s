# LeetCode 2350. Shortest Impossible Sequence of Rolls
# int shortestSequence(int *rolls, int rollsSize, int k)
# 长度 L 的所有序列都能作为子序列出现，当且仅当能依次找到 L 组完整的 1..k。
# 扫描 rolls，收集当前组中未出现过的点数；收齐 k 个就算完成一组，组数加一。
# 最终答案为组数 + 1。
#
# System V AMD64 ABI: rdi = rolls, esi = rollsSize, edx = k, 返回值 eax

    .text
    .globl  shortestSequence
    .type   shortestSequence, @function
shortestSequence:
    leaq    ss_seen(%rip), %r8
    xorl    %ecx, %ecx
.Lss_clear_start:
    cmpl    %edx, %ecx
    jg      .Lss_cleared_start
    movb    $0, (%r8,%rcx)
    incl    %ecx
    jmp     .Lss_clear_start
.Lss_cleared_start:
    xorl    %r9d, %r9d              # distinct count in current group
    movl    $1, %r10d               # answer = completed groups + 1
    xorl    %ecx, %ecx              # index
.Lss_loop:
    cmpl    %esi, %ecx
    jge     .Lss_done
    movl    (%rdi,%rcx,4), %eax     # roll value
    cmpb    $0, (%r8,%rax)
    jne     .Lss_next
    movb    $1, (%r8,%rax)
    incl    %r9d
    cmpl    %edx, %r9d
    jl      .Lss_next
    incl    %r10d                   # 完成一组
    xorl    %r9d, %r9d
    movl    $1, %r11d
.Lss_clear:
    cmpl    %edx, %r11d
    jg      .Lss_cleared
    movb    $0, (%r8,%r11)
    incl    %r11d
    jmp     .Lss_clear
.Lss_cleared:
.Lss_next:
    incl    %ecx
    jmp     .Lss_loop
.Lss_done:
    movl    %r10d, %eax
    ret
    .size   shortestSequence, .-shortestSequence

    .bss
ss_seen:
    .zero   100001                  # 每个点数是否已在当前组出现

    .section .note.GNU-stack,"",@progbits
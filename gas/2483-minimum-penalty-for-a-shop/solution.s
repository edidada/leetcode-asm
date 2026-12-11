# LeetCode 2483. Minimum Penalty for a Shop
# int bestClosingTime(char *customers)
# 设关门时刻为 j，惩罚 = [0, j) 中 'N' 的数量 + [j, n) 中 'Y' 的数量。
# 从 j = 0 开始向右扫描，维护前缀 N 数与后缀 Y 数，
# 取最小惩罚的最早时刻。
#
# System V AMD64 ABI: rdi = customers, 返回值 eax

    .text
    .globl  bestClosingTime
    .type   bestClosingTime, @function
bestClosingTime:
    xorl    %eax, %eax              # total Y
    xorl    %ecx, %ecx              # length
.Lbct_scan:
    movzbl  (%rdi,%rcx), %edx
    testb   %dl, %dl
    jz      .Lbct_scanned
    cmpb    $89, %dl                # 'Y'
    jne     .Lbct_scan_next
    incl    %eax
.Lbct_scan_next:
    incl    %ecx
    jmp     .Lbct_scan
.Lbct_scanned:
    movl    %eax, %r8d              # suffix Y
    xorl    %r9d, %r9d              # prefix N
    xorl    %r10d, %r10d            # best hour
    movl    %eax, %r11d             # best penalty (hour 0)
    xorl    %esi, %esi              # current hour

.Lbct_loop:
    movl    %r9d, %edx
    addl    %r8d, %edx              # penalty at this hour
    cmpl    %r11d, %edx
    jge     .Lbct_no_better
    movl    %edx, %r11d
    movl    %esi, %r10d
.Lbct_no_better:
    cmpl    %ecx, %esi
    jge     .Lbct_done
    movzbl  (%rdi,%rsi), %edx
    cmpb    $89, %dl
    jne     .Lbct_is_n
    decl    %r8d
    jmp     .Lbct_advance
.Lbct_is_n:
    incl    %r9d
.Lbct_advance:
    incl    %esi
    jmp     .Lbct_loop

.Lbct_done:
    movl    %r10d, %eax
    ret
    .size   bestClosingTime, .-bestClosingTime

    .section .note.GNU-stack,"",@progbits
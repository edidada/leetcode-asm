# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3499. Maximize Active Section with Trade I
    # int maxActiveSectionsAfterTrade(char *s)
    # 一次交换等价于把某个 1 段两侧的两个 0 段合并成 1，净增益为两段 0 的长度和。
    # 统计总 1 数，再扫描所有相邻的 0 段对，取最大增益。
    #
    # System V AMD64 ABI: rdi = s
    .text
    .globl maxActiveSectionsAfterTrade
maxActiveSectionsAfterTrade:
    xorl %eax, %eax  # 总 1 数
    xorl %r8d, %r8d  # 最大增益
    movl $-1, %r9d  # 前一个 0 段长度（-1 表示不存在）
    xorl %ecx, %ecx  # i
.LmaxActiveSectionsAfterTradeouter:
    cmpb $0, (%rdi,%rcx,1)
    je .LmaxActiveSectionsAfterTradedone
    movl %ecx, %edx  # j = i
.LmaxActiveSectionsAfterTraderun:
    cmpb $0, (%rdi,%rdx,1)
    je .LmaxActiveSectionsAfterTraderun_end
    movb (%rdi,%rdx,1), %r10b
    cmpb (%rdi,%rcx,1), %r10b
    jne .LmaxActiveSectionsAfterTraderun_end
    incl %edx
    jmp .LmaxActiveSectionsAfterTraderun
.LmaxActiveSectionsAfterTraderun_end:
    movl %edx, %r11d
    subl %ecx, %r11d  # 本段长度
    cmpb $49, (%rdi,%rcx,1)
    jne .LmaxActiveSectionsAfterTradezero_run
    addl %r11d, %eax
    jmp .LmaxActiveSectionsAfterTradenext
.LmaxActiveSectionsAfterTradezero_run:
    cmpl $0, %r9d
    jl .LmaxActiveSectionsAfterTradeset_prev
    leal (%r9d,%r11d,1), %r10d
    cmpl %r8d, %r10d
    jle .LmaxActiveSectionsAfterTradeset_prev
    movl %r10d, %r8d
.LmaxActiveSectionsAfterTradeset_prev:
    movl %r11d, %r9d
.LmaxActiveSectionsAfterTradenext:
    movl %edx, %ecx
    jmp .LmaxActiveSectionsAfterTradeouter
.LmaxActiveSectionsAfterTradedone:
    addl %r8d, %eax
    ret
    .section .note.GNU-stack,"",@progbits


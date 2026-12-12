# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 933. Number of Recent Calls
    # RecentCounter* recentCounterCreate(void)
    # int recentCounterPing(RecentCounter* obj, int t)
    # void recentCounterFree(RecentCounter* obj)
    #
    # 用一个静态计数器对象，ping 时把时间戳写进数组并统计 [t-3000, t] 内的个数。
    .equ MAXP, 20000
    .bss
    .balign 8
calls:
    .zero 20000 * 4
state:
    .zero 1 * 4
    .text
    .globl recentCounterCreate
recentCounterCreate:
    leaq state(%rip), %rax
    movl $0, (%rax)
    ret
    .globl recentCounterPing
recentCounterPing:
    leaq state(%rip), %r8
    movl (%r8), %eax  # 已记录数
    leaq calls(%rip), %rcx
    movslq %eax, %rdx
    movl %esi, (%rcx,%rdx,4)
    incl %eax
    movl %eax, (%r8)
    # 统计 >= t-3000
    movl %esi, %r9d
    subl $3000, %r9d
    xorl %r10d, %r10d  # 计数
    xorl %edx, %edx
.LrecentCounterCreatecnt:
    cmpl %eax, %edx
    jge .LrecentCounterCreatedone
    movslq %edx, %r11
    movl (%rcx,%r11,4), %r11d
    cmpl %r9d, %r11d
    jl .LrecentCounterCreaten
    incl %r10d
.LrecentCounterCreaten:
    incl %edx
    jmp .LrecentCounterCreatecnt
.LrecentCounterCreatedone:
    movl %r10d, %eax
    ret
    .globl recentCounterFree
recentCounterFree:
    ret
    .section .note.GNU-stack,"",@progbits


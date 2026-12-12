# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3238. Find the Number of Winning Players
    # int winningPlayerCount(int n, int **pick, int pickSize, int *pickColSize)
    # 统计每个 (玩家, 颜色) 的球数，玩家 i 只要存在某颜色数量 > i 就获胜。
    #
    # System V AMD64 ABI: edi = n, rsi = pick, edx = pickSize
    .bss
    .balign 4
win_cnt:
    .zero 256 * 4
    .text
    .globl winningPlayerCount
winningPlayerCount:
    pushq %r12
    movl %edi, %r12d  # n
    movq %rsi, %r9  # pick
    movl %edx, %r10d  # pickSize
    leaq win_cnt(%rip), %r11
    xorl %ecx, %ecx
.LwinningPlayerCountclear:
    cmpl $256, %ecx
    jge .LwinningPlayerCountcleared
    movl $0, (%r11,%rcx,4)
    incl %ecx
    jmp .LwinningPlayerCountclear
.LwinningPlayerCountcleared:
    xorl %ecx, %ecx
.LwinningPlayerCountfill:
    cmpl %r10d, %ecx
    jge .LwinningPlayerCountfilled
    movq (%r9,%rcx,8), %rax
    movl (%rax), %edx  # player
    movl 4(%rax), %eax  # color
    shll $4, %edx
    addl %eax, %edx
    incl (%r11,%rdx,4)
    incl %ecx
    jmp .LwinningPlayerCountfill
.LwinningPlayerCountfilled:
    xorl %r8d, %r8d  # winner count
    xorl %ecx, %ecx  # player
.LwinningPlayerCountplayers:
    cmpl %r12d, %ecx
    jge .LwinningPlayerCountdone
    movl %ecx, %edx
    shll $4, %edx
    xorl %eax, %eax  # color
.LwinningPlayerCountcolors:
    cmpl $10, %eax
    jg .LwinningPlayerCountnext_player
    movl %edx, %esi
    addl %eax, %esi
    movl (%r11,%rsi,4), %esi
    cmpl %ecx, %esi
    jg .LwinningPlayerCountwin
    incl %eax
    jmp .LwinningPlayerCountcolors
.LwinningPlayerCountwin:
    incl %r8d
.LwinningPlayerCountnext_player:
    incl %ecx
    jmp .LwinningPlayerCountplayers
.LwinningPlayerCountdone:
    movl %r8d, %eax
    popq %r12
    ret
    .section .note.GNU-stack,"",@progbits


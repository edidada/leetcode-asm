# LeetCode 1744. Can You Eat Your Favorite Candy on Your Favorite Day?
# bool canEat(int *candiesCount, int candiesCountSize, int **queries,
#             int queriesSize, int *queriesColSize)
# 前缀和加区间判断：
#   到第 day 天结束时最多能吃 (day+1)*cap 颗；
#   到第 day 天开始时最少已经吃了 day 颗（每天至少 1 颗）。
# 能吃到 favoriteType 等价于：
#   prefix[favoriteType] 小于 (day+1)*cap
#   且 prefix[favoriteType+1] 不小于 day+1。
#
# System V AMD64 ABI:
#   rdi = candiesCount, esi = candiesCountSize, rdx = queries,
#   ecx = queriesSize, r8 = queriesColSize

    .text
    .globl  canEat
    .type   canEat, @function
canEat:
    pushq   %rbx

    movl    %ecx, %r10d             # queriesSize
    leaq    ce_prefix(%rip), %r9
    movq    $0, (%r9)
    xorl    %r11d, %r11d            # 前缀和
    xorl    %ecx, %ecx
.Lce_prefix:
    cmpl    %esi, %ecx
    jge     .Lce_queries
    movslq  (%rdi,%rcx,4), %rax
    addq    %rax, %r11
    movq    %r11, 8(%r9,%rcx,8)
    incl    %ecx
    jmp     .Lce_prefix

.Lce_queries:
    xorl    %ecx, %ecx
.Lce_q_loop:
    cmpl    %r10d, %ecx
    jge     .Lce_all_true
    movq    (%rdx,%rcx,8), %r11     # query 指针

    movslq  (%r11), %rax            # favoriteType
    movslq  4(%r11), %rbx           # favoriteDay
    movslq  8(%r11), %rdi           # dailyCap

    incq    %rbx                    # day + 1

    movq    (%r9,%rax,8), %r11      # 该类型之前的糖果数
    imulq   %rbx, %rdi              # (day+1) * cap
    cmpq    %rdi, %r11
    jge     .Lce_false

    movq    8(%r9,%rax,8), %r11     # 包含该类型的糖果数
    cmpq    %rbx, %r11
    jl      .Lce_false

    incl    %ecx
    jmp     .Lce_q_loop

.Lce_all_true:
    movl    $1, %eax
    popq    %rbx
    ret
.Lce_false:
    xorl    %eax, %eax
    popq    %rbx
    ret
    .size   canEat, .-canEat

    .bss
    .align  8
ce_prefix:
    .zero   800040

    .section .note.GNU-stack,"",@progbits
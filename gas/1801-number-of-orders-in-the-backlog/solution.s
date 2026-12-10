# LeetCode 1801. Number of Orders in the Backlog
# int getNumberOfBacklogOrders(int **orders, int ordersSize, int *ordersColSize)
# 模拟订单撮合：
#   - 买单积压按价格降序保存（价格最高的优先撮合）；
#   - 卖单积压按价格升序保存（价格最低的优先撮合）。
# 新买单能吃掉所有价格不高于它的卖单；新卖单能吃掉所有价格不低于它的买单。
# 无法撮合的数量按价格插入对应积压。最后统计剩余总量并对 1e9+7 取模。
#
# System V AMD64 ABI: rdi = orders, esi = ordersSize, rdx = ordersColSize,
#                     返回值 eax

    .text
    .globl  getNumberOfBacklogOrders
    .type   getNumberOfBacklogOrders, @function
getNumberOfBacklogOrders:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %rbx              # orders
    movl    %esi, %r12d             # ordersSize
    xorl    %r13d, %r13d            # 买单数量
    xorl    %r14d, %r14d            # 卖单数量
    xorl    %r15d, %r15d            # 订单下标

.Lbo_order_loop:
    cmpl    %r12d, %r15d
    jge     .Lbo_total_init
    movq    (%rbx,%r15,8), %rax
    movl    (%rax), %r8d            # price
    movl    4(%rax), %r9d           # amount
    movl    8(%rax), %r10d          # type
    testl   %r10d, %r10d
    jnz     .Lbo_sell_order

    # ---------------- 买单 ----------------
.Lbo_buy_match:
    testl   %r9d, %r9d
    jz      .Lbo_next_order
    testl   %r14d, %r14d
    jz      .Lbo_buy_insert
    leaq    backlog_sell_price(%rip), %rcx
    movl    (%rcx), %eax
    cmpl    %eax, %r8d
    jl      .Lbo_buy_insert
    leaq    backlog_sell_amt(%rip), %rdx
    movl    (%rdx), %r11d
    cmpl    %r11d, %r9d
    jb      .Lbo_buy_partial

    # 买单数量不小于卖单数量，吃掉整条卖单
    subl    %r11d, %r9d
    decl    %r14d
    xorl    %esi, %esi
.Lbo_shift_sell_after_buy:
    cmpl    %r14d, %esi
    jge     .Lbo_buy_match
    movl    4(%rcx,%rsi,4), %eax
    movl    %eax, (%rcx,%rsi,4)
    movl    4(%rdx,%rsi,4), %eax
    movl    %eax, (%rdx,%rsi,4)
    incl    %esi
    jmp     .Lbo_shift_sell_after_buy

.Lbo_buy_partial:
    # 只吃掉部分卖单
    subl    %r9d, %r11d
    movl    %r11d, (%rdx)
    xorl    %r9d, %r9d
    jmp     .Lbo_buy_insert

.Lbo_buy_insert:
    testl   %r9d, %r9d
    jz      .Lbo_next_order
    leaq    backlog_buy_price(%rip), %rcx
    leaq    backlog_buy_amt(%rip), %rdx
    xorl    %esi, %esi
.Lbo_find_buy_pos:
    cmpl    %r13d, %esi
    jge     .Lbo_insert_buy
    movl    (%rcx,%rsi,4), %eax
    cmpl    %r8d, %eax
    jle     .Lbo_insert_buy
    incl    %esi
    jmp     .Lbo_find_buy_pos
.Lbo_insert_buy:
    movl    %r13d, %eax
.Lbo_shift_buy_right:
    cmpl    %esi, %eax
    jle     .Lbo_place_buy
    movl    -4(%rcx,%rax,4), %r11d
    movl    %r11d, (%rcx,%rax,4)
    movl    -4(%rdx,%rax,4), %r11d
    movl    %r11d, (%rdx,%rax,4)
    decl    %eax
    jmp     .Lbo_shift_buy_right
.Lbo_place_buy:
    movl    %r8d, (%rcx,%rsi,4)
    movl    %r9d, (%rdx,%rsi,4)
    incl    %r13d
    jmp     .Lbo_next_order

    # ---------------- 卖单 ----------------
.Lbo_sell_order:
.Lbo_sell_match:
    testl   %r9d, %r9d
    jz      .Lbo_next_order
    testl   %r13d, %r13d
    jz      .Lbo_sell_insert
    leaq    backlog_buy_price(%rip), %rcx
    movl    (%rcx), %eax
    cmpl    %r8d, %eax
    jl      .Lbo_sell_insert
    leaq    backlog_buy_amt(%rip), %rdx
    movl    (%rdx), %r11d
    cmpl    %r11d, %r9d
    jb      .Lbo_sell_partial

    # 卖单数量不小于买单数量，吃掉整条买单
    subl    %r11d, %r9d
    decl    %r13d
    xorl    %esi, %esi
.Lbo_shift_buy_after_sell:
    cmpl    %r13d, %esi
    jge     .Lbo_sell_match
    movl    4(%rcx,%rsi,4), %eax
    movl    %eax, (%rcx,%rsi,4)
    movl    4(%rdx,%rsi,4), %eax
    movl    %eax, (%rdx,%rsi,4)
    incl    %esi
    jmp     .Lbo_shift_buy_after_sell

.Lbo_sell_partial:
    subl    %r9d, %r11d
    movl    %r11d, (%rdx)
    xorl    %r9d, %r9d
    jmp     .Lbo_sell_insert

.Lbo_sell_insert:
    testl   %r9d, %r9d
    jz      .Lbo_next_order
    leaq    backlog_sell_price(%rip), %rcx
    leaq    backlog_sell_amt(%rip), %rdx
    xorl    %esi, %esi
.Lbo_find_sell_pos:
    cmpl    %r14d, %esi
    jge     .Lbo_insert_sell
    movl    (%rcx,%rsi,4), %eax
    cmpl    %r8d, %eax
    jge     .Lbo_insert_sell
    incl    %esi
    jmp     .Lbo_find_sell_pos
.Lbo_insert_sell:
    movl    %r14d, %eax
.Lbo_shift_sell_right:
    cmpl    %esi, %eax
    jle     .Lbo_place_sell
    movl    -4(%rcx,%rax,4), %r11d
    movl    %r11d, (%rcx,%rax,4)
    movl    -4(%rdx,%rax,4), %r11d
    movl    %r11d, (%rdx,%rax,4)
    decl    %eax
    jmp     .Lbo_shift_sell_right
.Lbo_place_sell:
    movl    %r8d, (%rcx,%rsi,4)
    movl    %r9d, (%rdx,%rsi,4)
    incl    %r14d
    jmp     .Lbo_next_order

.Lbo_next_order:
    incl    %r15d
    jmp     .Lbo_order_loop

.Lbo_total_init:
    leaq    backlog_buy_amt(%rip), %rcx
    xorl    %eax, %eax
    xorl    %esi, %esi
.Lbo_sum_buy:
    cmpl    %r13d, %esi
    jge     .Lbo_sum_sell_init
    movl    (%rcx,%rsi,4), %edx
    addq    %rdx, %rax
    incl    %esi
    jmp     .Lbo_sum_buy
.Lbo_sum_sell_init:
    leaq    backlog_sell_amt(%rip), %rcx
    xorl    %esi, %esi
.Lbo_sum_sell:
    cmpl    %r14d, %esi
    jge     .Lbo_mod
    movl    (%rcx,%rsi,4), %edx
    addq    %rdx, %rax
    incl    %esi
    jmp     .Lbo_sum_sell
.Lbo_mod:
    movq    $1000000007, %rcx
    xorl    %edx, %edx
    divq    %rcx
    movl    %edx, %eax

    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   getNumberOfBacklogOrders, .-getNumberOfBacklogOrders

    .bss
    .align  4
backlog_buy_price:
    .zero   4020
backlog_sell_price:
    .zero   4020
backlog_buy_amt:
    .zero   4020
backlog_sell_amt:
    .zero   4020

    .section .note.GNU-stack,"",@progbits
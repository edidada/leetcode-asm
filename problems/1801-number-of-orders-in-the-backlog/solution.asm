; LeetCode 1801. Number of Orders in the Backlog
; int getNumberOfBacklogOrders(int **orders, int ordersSize, int *ordersColSize)
; 模拟订单撮合：
;   - 买单积压按价格降序保存（价格最高的优先撮合）；
;   - 卖单积压按价格升序保存（价格最低的优先撮合）。
; 新买单能吃掉所有价格不高于它的卖单；新卖单能吃掉所有价格不低于它的买单。
; 无法撮合的数量按价格插入对应积压。最后统计剩余总量并对 1e9+7 取模。
;
; System V AMD64 ABI: rdi = orders, esi = ordersSize, rdx = ordersColSize,
;                     返回值 eax

default rel

section .bss
align 4
backlog_buy_price:
    resd 1005
backlog_sell_price:
    resd 1005
backlog_buy_amt:
    resd 1005
backlog_sell_amt:
    resd 1005

section .text
global getNumberOfBacklogOrders
getNumberOfBacklogOrders:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdi                ; orders
    mov     r12d, esi               ; ordersSize
    xor     r13d, r13d              ; 买单数量
    xor     r14d, r14d              ; 卖单数量
    xor     r15d, r15d              ; 订单下标

.order_loop:
    cmp     r15d, r12d
    jge     .total_init
    mov     rax, qword [rbx + r15*8]
    mov     r8d, dword [rax]        ; price
    mov     r9d, dword [rax + 4]    ; amount
    mov     r10d, dword [rax + 8]   ; type
    test    r10d, r10d
    jnz     .sell_order

    ; ---------------- 买单 ----------------
.buy_match:
    test    r9d, r9d
    jz      .next_order
    test    r14d, r14d
    jz      .buy_insert
    lea     rcx, [rel backlog_sell_price]
    mov     eax, dword [rcx]
    cmp     r8d, eax
    jl      .buy_insert
    lea     rdx, [rel backlog_sell_amt]
    mov     r11d, dword [rdx]
    cmp     r9d, r11d
    jb      .buy_partial

    ; 买单数量 >= 卖单数量，吃掉整条卖单
    sub     r9d, r11d
    dec     r14d
    xor     esi, esi
.shift_sell_after_buy:
    cmp     esi, r14d
    jge     .buy_match
    mov     eax, dword [rcx + rsi*4 + 4]
    mov     dword [rcx + rsi*4], eax
    mov     eax, dword [rdx + rsi*4 + 4]
    mov     dword [rdx + rsi*4], eax
    inc     esi
    jmp     .shift_sell_after_buy

.buy_partial:
    ; 只吃掉部分卖单
    sub     r11d, r9d
    mov     dword [rdx], r11d
    xor     r9d, r9d
    jmp     .buy_insert

.buy_insert:
    test    r9d, r9d
    jz      .next_order
    lea     rcx, [rel backlog_buy_price]
    lea     rdx, [rel backlog_buy_amt]
    xor     esi, esi
.find_buy_pos:
    cmp     esi, r13d
    jge     .insert_buy
    mov     eax, dword [rcx + rsi*4]
    cmp     eax, r8d
    jle     .insert_buy
    inc     esi
    jmp     .find_buy_pos
.insert_buy:
    mov     eax, r13d
.shift_buy_right:
    cmp     eax, esi
    jle     .place_buy
    mov     r11d, dword [rcx + rax*4 - 4]
    mov     dword [rcx + rax*4], r11d
    mov     r11d, dword [rdx + rax*4 - 4]
    mov     dword [rdx + rax*4], r11d
    dec     eax
    jmp     .shift_buy_right
.place_buy:
    mov     dword [rcx + rsi*4], r8d
    mov     dword [rdx + rsi*4], r9d
    inc     r13d
    jmp     .next_order

    ; ---------------- 卖单 ----------------
.sell_order:
.sell_match:
    test    r9d, r9d
    jz      .next_order
    test    r13d, r13d
    jz      .sell_insert
    lea     rcx, [rel backlog_buy_price]
    mov     eax, dword [rcx]
    cmp     eax, r8d
    jl      .sell_insert
    lea     rdx, [rel backlog_buy_amt]
    mov     r11d, dword [rdx]
    cmp     r9d, r11d
    jb      .sell_partial

    ; 卖单数量 >= 买单数量，吃掉整条买单
    sub     r9d, r11d
    dec     r13d
    xor     esi, esi
.shift_buy_after_sell:
    cmp     esi, r13d
    jge     .sell_match
    mov     eax, dword [rcx + rsi*4 + 4]
    mov     dword [rcx + rsi*4], eax
    mov     eax, dword [rdx + rsi*4 + 4]
    mov     dword [rdx + rsi*4], eax
    inc     esi
    jmp     .shift_buy_after_sell

.sell_partial:
    sub     r11d, r9d
    mov     dword [rdx], r11d
    xor     r9d, r9d
    jmp     .sell_insert

.sell_insert:
    test    r9d, r9d
    jz      .next_order
    lea     rcx, [rel backlog_sell_price]
    lea     rdx, [rel backlog_sell_amt]
    xor     esi, esi
.find_sell_pos:
    cmp     esi, r14d
    jge     .insert_sell
    mov     eax, dword [rcx + rsi*4]
    cmp     eax, r8d
    jge     .insert_sell
    inc     esi
    jmp     .find_sell_pos
.insert_sell:
    mov     eax, r14d
.shift_sell_right:
    cmp     eax, esi
    jle     .place_sell
    mov     r11d, dword [rcx + rax*4 - 4]
    mov     dword [rcx + rax*4], r11d
    mov     r11d, dword [rdx + rax*4 - 4]
    mov     dword [rdx + rax*4], r11d
    dec     eax
    jmp     .shift_sell_right
.place_sell:
    mov     dword [rcx + rsi*4], r8d
    mov     dword [rdx + rsi*4], r9d
    inc     r14d
    jmp     .next_order

.next_order:
    inc     r15d
    jmp     .order_loop

.total_init:
    lea     rcx, [rel backlog_buy_amt]
    xor     eax, eax
    xor     esi, esi
.sum_buy:
    cmp     esi, r13d
    jge     .sum_sell_init
    mov     edx, dword [rcx + rsi*4]
    add     rax, rdx
    inc     esi
    jmp     .sum_buy
.sum_sell_init:
    lea     rcx, [rel backlog_sell_amt]
    xor     esi, esi
.sum_sell:
    cmp     esi, r14d
    jge     .mod
    mov     edx, dword [rcx + rsi*4]
    add     rax, rdx
    inc     esi
    jmp     .sum_sell
.mod:
    mov     rcx, 1000000007
    xor     edx, edx
    div     rcx
    mov     eax, edx

    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

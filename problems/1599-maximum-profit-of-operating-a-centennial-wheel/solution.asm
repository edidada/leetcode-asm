; LeetCode 1599. Maximum Profit of Operating a Centennial Wheel
; int minOperationsMaxProfit(int *customers, int customersSize,
;                            int boardingCost, int runningCost)
; 按轮次模拟：每轮先到达一批游客，最多让 4 人上轮，更新累计利润。
; 利润首次/再次变大时记录轮数，最终利润不为正返回 -1。
;
; System V AMD64 ABI: rdi = customers, esi = customersSize,
;                     edx = boardingCost, ecx = runningCost

default rel

section .text
global minOperationsMaxProfit
minOperationsMaxProfit:
    push    r12
    push    r13

    mov     r10d, edx               ; boardingCost
    mov     r11d, ecx               ; runningCost
    xor     r8d, r8d                ; waiting
    xor     r9d, r9d                ; 已到达的批次下标
    xor     eax, eax                ; 当前利润
    xor     ecx, ecx                ; 轮数
    xor     r12d, r12d              ; 最大利润
    mov     r13d, -1                ; 最大利润对应轮数

.loop:
    cmp     r9d, esi
    jge     .check_idle
    add     r8d, dword [rdi + r9*4]
    inc     r9d
    jmp     .board

.check_idle:
    test    r8d, r8d
    je      .done                   ; 没有等待游客，也没有新游客

.board:
    mov     edx, r8d
    cmp     edx, 4
    jle     .take_ok
    mov     edx, 4                  ; 每轮最多 4 人
.take_ok:
    sub     r8d, edx

    imul    edx, r10d
    sub     edx, r11d               ; 本轮收益
    add     eax, edx
    inc     ecx

    cmp     eax, r12d
    jle     .loop
    mov     r12d, eax
    mov     r13d, ecx
    jmp     .loop

.done:
    mov     eax, r13d
    pop     r13
    pop     r12
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

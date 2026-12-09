; LeetCode 3652. Best Time to Buy and Sell Stock using Strategy
; long long maxProfit(int *prices, int pricesSize, int *strategy, int strategySize, int k)
; 先用前缀和得到原策略的利润，再枚举每个长度为 k 的窗口：
; 窗口内后 k/2 天改成「卖出」，前 k/2 天改成「持有」，
; 收益增量 = sum(prices[后半]) - sum(strategy*prices[整个窗口])。
;
; System V AMD64 ABI: rdi = prices, esi = pricesSize, rdx = strategy, ecx = strategySize, r8d = k

default rel

section .bss
align 8
pf_prices:  resq 100005
pf_strat:   resq 100005

section .text
global maxProfit
maxProfit:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; prices
    mov     r13d, esi               ; n
    mov     r14, rdx                ; strategy
    mov     r15d, r8d               ; k
    lea     rbx, [rel pf_prices]
    lea     r11, [rel pf_strat]

    xor     ecx, ecx
    xor     r10, r10
    xor     r9, r9
.sum:
    cmp     ecx, r13d
    jge     .prep
    movsxd  rax, dword [r12 + rcx*4]
    add     r10, rax
    mov     [rbx + rcx*8], r10
    movsxd  rdx, dword [r14 + rcx*4]
    imul    rax, rdx
    add     r9, rax
    mov     [r11 + rcx*8], r9
    inc     ecx
    jmp     .sum

.prep:
    mov     eax, r15d
    shr     eax, 1
    mov     ebp, eax                ; half = k / 2
    movsxd  rsi, r13d
    dec     rsi
    mov     r10, [r11 + rsi*8]      ; 不修改时的利润
    xor     ecx, ecx

.wloop:
    lea     eax, [rcx + r15]
    cmp     eax, r13d
    jg      .done
    dec     eax                     ; end = s + k - 1
    movsxd  rsi, eax
    mov     r9, [rbx + rsi*8]       ; P[end]
    mov     r8, [r11 + rsi*8]       ; SP[end]

    mov     edi, ecx
    add     edi, ebp
    sub     edi, 1                  ; s + half - 1
    js      .no_p
    movsxd  rdi, edi
    sub     r9, [rbx + rdi*8]
.no_p:
    mov     edi, ecx
    sub     edi, 1                  ; s - 1
    js      .no_sp
    movsxd  rdi, edi
    sub     r8, [r11 + rdi*8]
.no_sp:
    sub     r9, r8                  ; delta
    movsxd  rsi, r13d
    dec     rsi
    mov     rax, [r11 + rsi*8]
    add     rax, r9                 ; base + delta
    cmp     rax, r10
    jle     .next
    mov     r10, rax
.next:
    inc     ecx
    jmp     .wloop

.done:
    mov     rax, r10
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

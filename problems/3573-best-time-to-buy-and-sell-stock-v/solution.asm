; LeetCode 3573. Best Time to Buy and Sell Stock V
; long long maximumProfit(int *prices, int pricesSize, int k)
; DP：dp0[j] = 不持仓，dp1[j] = 持有多头，dp2[j] = 持有空头，
; j 表示最多已用交易次数。每天从后往前更新，避免覆盖 dp0[j-1]。
;
; System V AMD64 ABI: rdi = prices, esi = pricesSize, edx = k

default rel

section .bss
align 8
pz_dp0:
    resq 1024
pz_dp1:
    resq 1024
pz_dp2:
    resq 1024

section .text
global maximumProfit
maximumProfit:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                 ; prices
    mov     r13d, esi                ; n
    mov     r14d, edx                ; k

    lea     r8, [rel pz_dp0]
    lea     r9, [rel pz_dp1]
    lea     r10, [rel pz_dp2]

    mov     qword [r8], 0
    movsxd  rax, dword [r12]         ; prices[0]
    mov     rdx, rax
    neg     rdx
    mov     ecx, 1
.init:
    cmp     ecx, r14d
    jg      .init_done
    mov     qword [r8 + rcx*8], 0
    mov     qword [r9 + rcx*8], rdx
    mov     qword [r10 + rcx*8], rax
    inc     ecx
    jmp     .init
.init_done:

    mov     ebx, 1
.day:
    cmp     ebx, r13d
    jge     .done
    movsxd  r11, dword [r12 + rbx*4] ; 今日价格

    mov     ecx, r14d
.tx:
    test    ecx, ecx
    jle     .next_day

    mov     rax, qword [r8 + rcx*8]      ; dp0[j]
    mov     rsi, qword [r9 + rcx*8]      ; dp1[j]
    mov     rdi, qword [r10 + rcx*8]     ; dp2[j]
    mov     rdx, qword [r8 + rcx*8 - 8]  ; dp0[j-1]

    ; new dp0 = max(dp0[j], dp1[j] + p, dp2[j] - p)
    mov     r15, rsi
    add     r15, r11
    cmp     r15, rax
    jle     .n0a
    mov     rax, r15
.n0a:
    mov     r15, rdi
    sub     r15, r11
    cmp     r15, rax
    jle     .n0b
    mov     rax, r15
.n0b:

    ; new dp1 = max(dp1[j], dp0[j-1] - p)
    mov     r15, rdx
    sub     r15, r11
    cmp     r15, rsi
    jle     .n1
    mov     rsi, r15
.n1:
    ; new dp2 = max(dp2[j], dp0[j-1] + p)
    mov     r15, rdx
    add     r15, r11
    cmp     r15, rdi
    jle     .n2
    mov     rdi, r15
.n2:
    mov     qword [r8 + rcx*8], rax
    mov     qword [r9 + rcx*8], rsi
    mov     qword [r10 + rcx*8], rdi

    dec     ecx
    jmp     .tx

.next_day:
    inc     ebx
    jmp     .day

.done:
    lea     r8, [rel pz_dp0]
    movsxd  rcx, r14d
    mov     rax, qword [r8 + rcx*8]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

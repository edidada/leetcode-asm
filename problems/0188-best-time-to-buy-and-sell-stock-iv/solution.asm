; LeetCode 188. Best Time to Buy and Sell Stock IV
; int maxProfit188(int k, int *prices, int pricesSize)
;
; k >= n/2 退化为不限次数；否则对 1..k 维护 buy/sell 状态做转移。

default rel

section .bss
align 4
buy188:  resd 505
sell188: resd 505

section .text

global maxProfit188
maxProfit188:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edi
    mov     rbp, rsi
    mov     r15d, edx
    lea     r13, [rel buy188]
    lea     r14, [rel sell188]

    test    r15d, r15d
    jz      .zero

    mov     eax, r15d
    shr     eax, 1
    cmp     r12d, eax
    jl      .dp

    xor     eax, eax
    mov     ecx, 1
.sum:
    cmp     ecx, r15d
    jge     .ret
    mov     edx, [rbp + rcx*4]
    mov     esi, [rbp + rcx*4 - 4]
    sub     edx, esi
    cmp     edx, 0
    jle     .sum_next
    add     eax, edx
.sum_next:
    inc     ecx
    jmp     .sum

.dp:
    xor     ecx, ecx
.init:
    cmp     ecx, r12d
    jg      .init_done
    mov     dword [r13 + rcx*4], 0xc0000000
    mov     dword [r14 + rcx*4], 0
    inc     ecx
    jmp     .init
.init_done:
    xor     ebx, ebx
.ploop:
    cmp     ebx, r15d
    jge     .fin
    mov     r8d, [rbp + rbx*4]
    mov     ecx, 1
.jloop:
    cmp     ecx, r12d
    jg      .jdone
    mov     eax, [r13 + rcx*4]
    add     eax, r8d
    mov     edx, [r14 + rcx*4]
    cmp     eax, edx
    jle     .sk
    mov     [r14 + rcx*4], eax
.sk:
    mov     eax, [r14 + rcx*4 - 4]
    sub     eax, r8d
    mov     edx, [r13 + rcx*4]
    cmp     eax, edx
    jle     .bk
    mov     [r13 + rcx*4], eax
.bk:
    inc     ecx
    jmp     .jloop
.jdone:
    inc     ebx
    jmp     .ploop
.fin:
    mov     eax, [r14 + r12*4]
    jmp     .ret
.zero:
    xor     eax, eax
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
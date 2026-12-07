; LeetCode 2291. Maximum Profit From Trading Stocks
; int maximumProfit(int *present, int presentSize, int *future, int futureSize, int budget)
; 0/1 背包。每只股票的成本是 present[i]，利润是 future[i] - present[i]。
;
; System V AMD64 ABI:
;   rdi = present, esi = presentSize, rdx = future, ecx = futureSize, r8d = budget

default rel

section .bss
align 4
mp_dp: resd 100005

section .text
global maximumProfit
maximumProfit:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    mov     r14, rdx
    mov     r15d, r8d
    lea     rbx, [rel mp_dp]

    ; dp[0..budget] = 0
    mov     rdi, rbx
    xor     eax, eax
    mov     ecx, r15d
    inc     ecx
    rep stosd

    xor     ebp, ebp                ; i
.item:
    cmp     ebp, r13d
    jge     .done
    mov     eax, dword [r12 + rbp*4] ; cost
    cmp     eax, r15d
    jg      .next_item
    mov     edx, dword [r14 + rbp*4]
    sub     edx, eax                ; profit
    jle     .next_item

    mov     ecx, r15d               ; b = budget
.capacity:
    cmp     ecx, eax
    jl      .next_item
    mov     esi, dword [rbx + rcx*4]
    mov     edi, ecx
    sub     edi, eax
    mov     edi, dword [rbx + rdi*4]
    add     edi, edx
    cmp     edi, esi
    jle     .skip
    mov     dword [rbx + rcx*4], edi
.skip:
    dec     ecx
    jmp     .capacity

.next_item:
    inc     ebp
    jmp     .item

.done:
    mov     eax, dword [rbx + r15*4]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

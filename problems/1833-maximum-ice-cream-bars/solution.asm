; LeetCode 1833. Maximum Ice Cream Bars
; int maxIceCream(int *costs, int costsSize, int coins)
; 计数排序后从最便宜的开始买，能买多少买多少。
;
; System V AMD64 ABI: rdi = costs, esi = n, edx = coins

default rel

section .bss
align 8
ic_cnt:  resd 100002

section .text
global maxIceCream
maxIceCream:
    push    rbx
    push    r12
    push    r13
    push    r14

    mov     r12, rdi                ; costs
    mov     r13d, esi               ; n
    mov     r14d, edx               ; coins
    lea     rbx, [rel ic_cnt]

    ; 清零计数
    xor     ecx, ecx
.clear:
    cmp     ecx, 100002
    jge     .fill
    mov     dword [rbx + rcx*4], 0
    inc     ecx
    jmp     .clear

.fill:
    xor     ecx, ecx
.fillloop:
    cmp     ecx, r13d
    jge     .buyinit
    movsxd  rax, ecx
    mov     edx, [r12 + rax*4]
    movsxd  rdx, edx
    inc     dword [rbx + rdx*4]
    inc     ecx
    jmp     .fillloop

.buyinit:
    xor     r8d, r8d                ; 已买数量
    mov     ecx, 1                  ; 价格
.buy:
    cmp     ecx, 100000
    jg      .done
    test    r14d, r14d
    jz      .done
    movsxd  rdx, ecx
    mov     r9d, [rbx + rdx*4]      ; 该价格的库存
    test    r9d, r9d
    jz      .nextprice
    ; 最多能买 min(库存, coins / 价格)
    mov     eax, r14d
    xor     edx, edx
    div     ecx                     ; eax = coins / price
    cmp     eax, r9d
    jle     .afford
    mov     eax, r9d
.afford:
    test    eax, eax
    jz      .done
    add     r8d, eax
    mov     edx, eax
    imul    edx, ecx
    sub     r14d, edx
.nextprice:
    inc     ecx
    jmp     .buy
.done:
    mov     eax, r8d
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
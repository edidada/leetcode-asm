; LeetCode 4014. Minimum Total Price After Applying Discounts
; double minPrice(int *prices, int pricesSize, int *discounts, int discountsSize)
; 排序后"贵的配大折扣"最省：价格降序、折扣降序，前 min(n,m) 对一一配对。
;
; System V AMD64 ABI: rdi = prices, esi = n, rdx = discounts, ecx = m

default rel

section .text
global minPrice
minPrice:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; prices
    mov     r13d, esi               ; n
    mov     r14, rdx                ; discounts
    mov     r15d, ecx               ; m

    ; 价格降序（插入排序）
    mov     ecx, 1
.pouter:
    cmp     ecx, r13d
    jge     .dinit
    movsxd  rax, ecx
    mov     edx, [r12 + rax*4]
    mov     r8d, ecx
.pshift:
    test    r8d, r8d
    jz      .pplace
    mov     eax, r8d
    dec     eax
    movsxd  r9, eax
    mov     r10d, [r12 + r9*4]
    cmp     r10d, edx
    jge     .pplace
    movsxd  r9, r8d
    mov     [r12 + r9*4], r10d
    dec     r8d
    jmp     .pshift
.pplace:
    movsxd  r9, r8d
    mov     [r12 + r9*4], edx
    inc     ecx
    jmp     .pouter

.dinit:
    mov     ecx, 1
.douter:
    cmp     ecx, r15d
    jge     .sum
    movsxd  rax, ecx
    mov     edx, [r14 + rax*4]
    mov     r8d, ecx
.dshift:
    test    r8d, r8d
    jz      .dplace
    mov     eax, r8d
    dec     eax
    movsxd  r9, eax
    mov     r10d, [r14 + r9*4]
    cmp     r10d, edx
    jge     .dplace
    movsxd  r9, r8d
    mov     [r14 + r9*4], r10d
    dec     r8d
    jmp     .dshift
.dplace:
    movsxd  r9, r8d
    mov     [r14 + r9*4], edx
    inc     ecx
    jmp     .douter

.sum:
    ; xmm0 = 原价总和
    xorpd   xmm0, xmm0
    xor     ecx, ecx
.sloop:
    cmp     ecx, r13d
    jge     .disc
    movsxd  rax, ecx
    cvtsi2sd xmm1, dword [r12 + rax*4]
    addsd   xmm0, xmm1
    inc     ecx
    jmp     .sloop

.disc:
    mov     r8d, r13d
    cmp     r8d, r15d
    jle     .pairinit
    mov     r8d, r15d
.pairinit:
    xor     ecx, ecx
.ploop:
    cmp     ecx, r8d
    jge     .done
    movsxd  rax, ecx
    cvtsi2sd xmm1, dword [r12 + rax*4]   ; p
    cvtsi2sd xmm2, dword [r14 + rax*4]   ; d
    mulsd   xmm1, xmm2
    movsd   xmm3, [rel p100]
    divsd   xmm1, xmm3                  ; p*d/100
    subsd   xmm0, xmm1
    inc     ecx
    jmp     .ploop
.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .rodata
align 8
p100:   dq 100.0

section .note.GNU-stack noalloc noexec nowrite progbits
; LeetCode 765. Couples Holding Hands
; int minSwapsCouples(int *row, int rowSize)
;
; 把每个座位对 (2i, 2i+1) 上两人的情侣编号合并到同一个集合，
; 最后答案是 情侣数 - 连通分量数。

default rel
%define MAXN 6000

section .bss
align 4
g_par: resd MAXN

section .text
global minSwapsCouples
minSwapsCouples:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14

    mov     rbx, rdi                ; row
    mov     r12d, esi
    shr     r12d, 1                 ; 情侣数

    lea     rdi, [rel g_par]
    xor     ecx, ecx
.init:
    cmp     ecx, r12d
    jge     .unions
    mov     [rdi + rcx*4], ecx
    inc     ecx
    jmp     .init

.unions:
    xor     r13d, r13d
.uloop:
    cmp     r13d, r12d
    jge     .count
    mov     eax, r13d
    shl     eax, 1
    movsxd  rax, eax
    mov     edi, [rbx + rax*4]
    shr     edi, 1
    call    uf_find
    mov     ebp, eax
    mov     eax, r13d
    shl     eax, 1
    inc     eax
    movsxd  rax, eax
    mov     edi, [rbx + rax*4]
    shr     edi, 1
    call    uf_find
    cmp     eax, ebp
    je      .unext
    lea     rdx, [rel g_par]
    movsxd  rcx, eax
    mov     [rdx + rcx*4], ebp
.unext:
    inc     r13d
    jmp     .uloop

.count:
    xor     r14d, r14d
    xor     r13d, r13d
.cloop:
    cmp     r13d, r12d
    jge     .done
    mov     edi, r13d
    call    uf_find
    cmp     eax, r13d
    jne     .cnext
    inc     r14d
.cnext:
    inc     r13d
    jmp     .cloop
.done:
    mov     eax, r12d
    sub     eax, r14d

    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; uf_find(edi) -> eax
uf_find:
    lea     rdx, [rel g_par]
    mov     eax, edi
.fl:
    movsxd  rcx, eax
    mov     esi, [rdx + rcx*4]
    cmp     esi, eax
    je      .fdone
    mov     eax, esi
    jmp     .fl
.fdone:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
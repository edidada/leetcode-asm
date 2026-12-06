; LeetCode 1774. Closest Dessert Cost
; int closestCost(int *baseCosts, int baseCostsSize,
;                 int *toppingCosts, int toppingCostsSize, int target)
; 对每个 base 做 DFS，遍历每个配料的 0 / 1 / 2 份，维护最接近 target 的成本；
; 距离相同时选择更小的成本。
;
; System V AMD64 ABI: rdi = baseCosts, esi = baseCostsSize,
;                     rdx = toppingCosts, ecx = toppingCostsSize,
;                     r8d = target

default rel

section .bss
align 4
dessert_n:
    resd 1
dessert_target:
    resd 1
dessert_best:
    resd 1
align 8
dessert_toppings:
    resq 1

section .text
global closestCost
closestCost:
    push    rbx
    push    r12
    push    r13
    mov     r12, rdi                ; baseCosts
    mov     r13d, esi               ; baseCostsSize
    mov     qword [rel dessert_toppings], rdx
    mov     dword [rel dessert_n], ecx
    mov     dword [rel dessert_target], r8d
    mov     dword [rel dessert_best], 0x3fffffff
    xor     ebx, ebx

.base_loop:
    cmp     ebx, r13d
    jge     .done
    mov     edi, dword [r12 + rbx*4]
    xor     esi, esi
    call    dessert_dfs
    inc     ebx
    jmp     .base_loop

.done:
    mov     eax, dword [rel dessert_best]
    pop     r13
    pop     r12
    pop     rbx
    ret

; void dessert_dfs(int cost, int idx)
; edi = 当前成本, esi = 配料下标
dessert_dfs:
    push    rbp
    mov     rbp, rsp
    cmp     esi, dword [rel dessert_n]
    je      .leaf

    push    rbx
    push    r12
    push    r13
    push    r14
    mov     ebx, edi                ; cost
    mov     r12d, esi               ; idx
    mov     r13, qword [rel dessert_toppings]
    movsxd  r14, dword [r13 + r12*4] ; topping cost

    ; 0 份
    mov     edi, ebx
    mov     esi, r12d
    inc     esi
    call    dessert_dfs

    ; 1 份
    mov     edi, ebx
    add     edi, r14d
    mov     esi, r12d
    inc     esi
    call    dessert_dfs

    ; 2 份
    mov     edi, r14d
    add     edi, edi
    add     edi, ebx
    mov     esi, r12d
    inc     esi
    call    dessert_dfs

    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    leave
    ret

.leaf:
    mov     eax, edi
    sub     eax, dword [rel dessert_target]
    mov     ecx, eax
    sar     ecx, 31
    xor     eax, ecx
    sub     eax, ecx                ; |cost - target|

    mov     edx, dword [rel dessert_best]
    mov     ecx, edx
    sub     ecx, dword [rel dessert_target]
    mov     esi, ecx
    sar     esi, 31
    xor     ecx, esi
    sub     ecx, esi                ; |best - target|

    cmp     eax, ecx
    jl      .update
    jg      .leaf_ret
    cmp     edi, edx                ; 距离相同取更小成本
    jge     .leaf_ret
.update:
    mov     dword [rel dessert_best], edi
.leaf_ret:
    leave
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

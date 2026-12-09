; LeetCode 3789. Minimum Cost to Acquire Required Items
; long long minimumCost(int cost1, int cost2, int costBoth, int need1, int need2)
; 枚举买多少个「双用」道具 t3（0..max(need1, need2)），
; 剩余需求分别用单项道具补齐，取总花费最小值。
;
; System V AMD64 ABI: edi = cost1, esi = cost2, edx = costBoth, ecx = need1, r8d = need2

default rel

section .text
global minimumCost
minimumCost:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    movsxd  r12, edi                ; cost1
    movsxd  r13, esi                ; cost2
    movsxd  r14, edx                ; costBoth
    mov     r15d, ecx               ; need1
    mov     ebx, r8d                ; need2
    mov     r10d, r15d
    cmp     r10d, ebx
    jge     .go
    mov     r10d, ebx
.go:
    mov     r9, 0x7fffffffffffffff  ; 最优花费
    xor     r11d, r11d              ; t3
.loop:
    cmp     r11d, r10d
    jg      .fin
    mov     rax, r11
    imul    rax, r14                ; t3 * costBoth
    mov     ecx, r15d
    sub     ecx, r11d
    jns     .r1
    xor     ecx, ecx
.r1:
    mov     esi, ecx
    mov     ecx, ebx
    sub     ecx, r11d
    jns     .r2
    xor     ecx, ecx
.r2:
    movsxd  rdx, esi
    mov     rdi, r12
    imul    rdi, rdx
    add     rax, rdi
    movsxd  rdx, ecx
    mov     rdi, r13
    imul    rdi, rdx
    add     rax, rdi
    cmp     rax, r9
    jge     .next
    mov     r9, rax
.next:
    inc     r11d
    jmp     .loop
.fin:
    mov     rax, r9
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
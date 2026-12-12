; LeetCode 1333. Filter Restaurants by Vegan-Friendly, Price and Distance
; int* filterRestaurants(int** restaurants, int n, int* colSize,
;                        int veganFriendly, int maxPrice, int maxDistance, int* returnSize)
;
; 先按条件过滤，写入 ratById[id]；再按 id 升序把 id 头插进 rating 桶，
; 于是每个桶里的链表天然是 id 降序；最后 rating 从高到低输出。

section .bss
align 16
ratById: resd 100002
head33:  resd 100002
next33:  resd 100002
out33:   resd 100002

section .text
global filterRestaurants
filterRestaurants:
    push    rbp
    mov     rbp, rsp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 56

    mov     rbx, rdi                  ; restaurants
    mov     r12d, esi                 ; n
    mov     [rsp+0], ecx              ; veganFriendly
    mov     [rsp+4], r8d              ; maxPrice
    mov     [rsp+8], r9d              ; maxDistance
    mov     rax, [rbp+16]
    mov     [rsp+16], rax             ; returnSize

    lea     rdi, [rel ratById]
    mov     ecx, 100002
    mov     eax, -1
    rep stosd

    ; 过滤
    xor     r13d, r13d
.fl:
    cmp     r13d, r12d
    jge     .fd
    mov     rax, [rbx + r13*8]
    cmp     dword [rsp+0], 1
    jne     .np
    cmp     dword [rax + 8], 1        ; veganFriendly 标记
    jne     .fln
.np:
    mov     edx, [rax + 12]           ; price
    cmp     edx, [rsp+4]
    jg      .fln
    mov     edx, [rax + 16]           ; distance
    cmp     edx, [rsp+8]
    jg      .fln
    mov     edx, [rax]                ; id
    mov     ecx, [rax + 4]            ; rating
    movsxd  rdx, edx
    lea     rsi, [rel ratById]
    mov     [rsi + rdx*4], ecx
.fln:
    inc     r13d
    jmp     .fl

.fd:
    lea     rdi, [rel head33]
    mov     ecx, 100002
    mov     eax, -1
    rep stosd

    ; 按 id 升序头插
    mov     ecx, 1
.bi:
    cmp     ecx, 100001
    jge     .bd
    lea     rdi, [rel ratById]
    mov     edx, [rdi + rcx*4]
    cmp     edx, -1
    je      .bin
    movsxd  rdx, edx
    lea     rsi, [rel head33]
    mov     eax, [rsi + rdx*4]
    lea     rdi, [rel next33]
    mov     [rdi + rcx*4], eax
    mov     [rsi + rdx*4], ecx
.bin:
    inc     ecx
    jmp     .bi

.bd:
    lea     r15, [rel out33]
    xor     r14d, r14d                ; 输出个数
    mov     ecx, 100000
.ol:
    test    ecx, ecx
    js      .od
    lea     rsi, [rel head33]
    mov     eax, [rsi + rcx*4]
.ow:
    cmp     eax, -1
    je      .oln
    mov     [r15 + r14*4], eax
    inc     r14d
    lea     rdi, [rel next33]
    mov     eax, [rdi + rax*4]
    jmp     .ow
.oln:
    dec     ecx
    jmp     .ol
.od:
    mov     rcx, [rsp+16]
    mov     [rcx], r14d
    lea     rax, [rel out33]
    add     rsp, 56
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
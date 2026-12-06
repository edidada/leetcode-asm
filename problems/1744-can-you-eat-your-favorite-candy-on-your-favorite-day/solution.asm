; LeetCode 1744. Can You Eat Your Favorite Candy on Your Favorite Day?
; bool canEat(int *candiesCount, int candiesCountSize, int **queries,
;             int queriesSize, int *queriesColSize)
; 前缀和 + 区间判断：
;   到第 day 天结束时最多能吃 (day+1)*cap 颗；
;   到第 day 天开始时最少已经吃了 day 颗（每天至少 1 颗）。
; 能吃到 favoriteType 等价于：
;   prefix[favoriteType] < (day+1)*cap
;   且 prefix[favoriteType+1] >= day+1
;
; System V AMD64 ABI:
;   rdi = candiesCount, esi = candiesCountSize, rdx = queries,
;   ecx = queriesSize, r8 = queriesColSize

default rel

section .bss
align 8
ce_prefix:
    resq 100005

section .text
global canEat
canEat:
    push    rbx

    mov     r10d, ecx               ; queriesSize
    lea     r9, [rel ce_prefix]
    mov     qword [r9], 0
    xor     r11d, r11d              ; 前缀和
    xor     ecx, ecx
.prefix:
    cmp     ecx, esi
    jge     .queries
    movsxd  rax, dword [rdi + rcx*4]
    add     r11, rax
    mov     [r9 + rcx*8 + 8], r11
    inc     ecx
    jmp     .prefix

.queries:
    xor     ecx, ecx
.q_loop:
    cmp     ecx, r10d
    jge     .all_true
    mov     r11, [rdx + rcx*8]      ; query 指针

    movsxd  rax, dword [r11]        ; favoriteType
    movsxd  rbx, dword [r11 + 4]    ; favoriteDay
    movsxd  rdi, dword [r11 + 8]    ; dailyCap

    inc     rbx                     ; day + 1

    mov     r11, [r9 + rax*8]       ; 该类型之前的糖果数
    imul    rdi, rbx                ; (day+1) * cap
    cmp     r11, rdi
    jge     .false

    mov     r11, [r9 + rax*8 + 8]   ; 包含该类型的糖果数
    cmp     r11, rbx
    jl      .false

    inc     ecx
    jmp     .q_loop

.all_true:
    mov     eax, 1
    pop     rbx
    ret
.false:
    xor     eax, eax
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

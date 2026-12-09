; LeetCode 3809. Best Reachable Tower
; int *bestTower(int **towers, int towersSize, int *towersColSize, int *center,
;                int centerSize, int radius, int *returnSize)
; 按曼哈顿距离筛出可达塔，取 q 最大者；q 相同取坐标字典序最小的；无解返回 {-1, -1}。
;
; System V AMD64 ABI: rdi = towers, esi = towersSize, rdx = towersColSize,
;                      rcx = center, r8d = centerSize, r9d = radius,
;                      第 7 个参数 returnSize 在 [rsp + 8]

default rel

section .bss
align 4
bt_bestq:   resd 1
bt_bestx:   resd 1
bt_besty:   resd 1
bt_res:     resd 2

section .text
global bestTower
bestTower:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; towers
    mov     r13d, esi               ; towersSize
    movsxd  rbx, dword [rcx]        ; cx
    movsxd  rbp, dword [rcx + 4]    ; cy
    movsxd  r14, r9d                ; radius
    mov     dword [rel bt_bestq], -1
    mov     dword [rel bt_bestx], -1
    mov     dword [rel bt_besty], -1
    xor     r15d, r15d              ; 下标
.loop:
    cmp     r15d, r13d
    jge     .fin
    mov     rsi, [r12 + r15*8]
    movsxd  rax, dword [rsi]        ; x
    movsxd  rdx, dword [rsi + 4]    ; y
    movsxd  rcx, dword [rsi + 8]    ; q
    mov     rdi, rax
    sub     rdi, rbx
    mov     r8, rdi
    sar     r8, 63
    xor     rdi, r8
    sub     rdi, r8
    mov     r9, rdx
    sub     r9, rbp
    mov     r8, r9
    sar     r8, 63
    xor     r9, r8
    sub     r9, r8
    add     rdi, r9                 ; 曼哈顿距离
    cmp     rdi, r14
    jg      .next
    mov     r8d, dword [rel bt_bestq]
    cmp     ecx, r8d
    jg      .take
    jl      .next
    mov     r8d, dword [rel bt_bestx]
    cmp     eax, r8d
    jl      .take
    jg      .next
    mov     r8d, dword [rel bt_besty]
    cmp     edx, r8d
    jge     .next
.take:
    mov     dword [rel bt_bestq], ecx
    mov     dword [rel bt_bestx], eax
    mov     dword [rel bt_besty], edx
.next:
    inc     r15d
    jmp     .loop
.fin:
    mov     rdi, [rsp + 56]         ; returnSize
    mov     dword [rdi], 2
    mov     ecx, dword [rel bt_bestx]
    mov     edx, dword [rel bt_besty]
    mov     dword [rel bt_res], ecx
    mov     dword [rel bt_res + 4], edx
    lea     rax, [rel bt_res]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
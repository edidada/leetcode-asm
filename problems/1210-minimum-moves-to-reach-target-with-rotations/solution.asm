; LeetCode 1210. Minimum Moves to Reach Target with Rotations
; int minimumMoves(int** grid, int gridSize, int* gridColSize)
;
; BFS 状态 (r, c, o)：蛇占两格。
;   o=0 水平：占 (r,c) 与 (r,c+1)
;   o=1 垂直：占 (r-1,c) 与 (r,c)   ← 记为「底行」
; 移动：水平只能右移；垂直只能下移；两种旋转都以端点为轴，落到相邻行/列。

section .bss
align 16
d_tab:  resd 20000
q_tab:  resd 20000

section .text
global minimumMoves
minimumMoves:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r15d, esi                 ; n
    mov     r14d, [rdx]               ; m
    mov     r13d, r15d
    imul    r13d, r14d                ; P = n*m

    lea     rdi, [rel d_tab]
    mov     ecx, r13d
    add     ecx, ecx
    mov     eax, -1
    rep stosd
    lea     rsi, [rel d_tab]
    lea     rdi, [rel q_tab]

    mov     dword [rsi], 0
    mov     dword [rdi], 0
    xor     r8d, r8d                  ; head
    mov     r9d, 1                    ; tail

.bfs:
    cmp     r8d, r9d
    jge     .fin
    mov     r10d, [rdi + r8*4]
    inc     r8d
    mov     eax, r10d
    mov     ecx, eax
    and     ecx, 1
    shr     eax, 1
    xor     edx, edx
    div     r14d                      ; eax=r, edx=c
    mov     ebp, eax
    mov     r12d, edx
    mov     r11d, [rsi + r10*4]
    inc     r11d
    test    ecx, ecx
    jnz     .vert

    ; ---- 水平 (r,c)
    lea     eax, [r12d+2]
    cmp     eax, r14d
    jge     .h_down
    mov     rax, [rbx + rbp*8]
    lea     rcx, [r12+2]
    cmp     byte [rax + rcx*4], 0
    jne     .h_down
    mov     eax, ebp
    imul    eax, r14d
    add     eax, r12d
    inc     eax
    add     eax, eax
    call    .pushst
.h_down:
    lea     eax, [rbp+1]
    cmp     eax, r15d
    jge     .next
    lea     eax, [r12d+1]
    cmp     eax, r14d
    jge     .next
    mov     rax, [rbx + rbp*8 + 8]
    lea     rcx, [r12+1]
    cmp     byte [rax + r12*4], 0
    jne     .next
    cmp     byte [rax + rcx*4], 0
    jne     .next
    lea     eax, [rbp+1]
    imul    eax, r14d
    add     eax, r12d
    add     eax, eax
    or      eax, 1
    call    .pushst
    lea     eax, [rbp+1]
    imul    eax, r14d
    add     eax, r12d
    inc     eax
    add     eax, eax
    or      eax, 1
    call    .pushst
    jmp     .next

.vert:
    ; ---- 垂直 (r-1,c)-(r,c)
    lea     eax, [rbp+1]
    cmp     eax, r15d
    jge     .v_rot
    mov     rax, [rbx + rbp*8 + 8]
    cmp     byte [rax + r12*4], 0
    jne     .v_rot
    lea     eax, [rbp+1]
    imul    eax, r14d
    add     eax, r12d
    add     eax, eax
    or      eax, 1
    call    .pushst
.v_rot:
    lea     eax, [r12d+1]
    cmp     eax, r14d
    jge     .next
    mov     rax, [rbx + rbp*8]
    lea     rcx, [r12+1]
    cmp     byte [rax + rcx*4], 0
    jne     .next
    mov     eax, ebp
    imul    eax, r14d
    add     eax, r12d
    add     eax, eax
    call    .pushst
    lea     eax, [rbp-1]
    test    eax, eax
    js      .next
    mov     rax, [rbx + rbp*8 - 8]
    lea     rcx, [r12+1]
    cmp     byte [rax + rcx*4], 0
    jne     .next
    lea     eax, [rbp-1]
    imul    eax, r14d
    add     eax, r12d
    add     eax, eax
    call    .pushst
.next:
    jmp     .bfs

.fin:
    lea     eax, [r15d-1]
    imul    eax, r14d
    add     eax, r14d
    sub     eax, 2
    add     eax, eax
    mov     ecx, eax
    mov     eax, [rsi + rcx*4]
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

; eax = 候选状态，r11d = 距离，r9d = tail
.pushst:
    mov     ecx, eax
    cmp     dword [rsi + rcx*4], -1
    jne     .pdone
    mov     [rsi + rcx*4], r11d
    mov     [rdi + r9*4], ecx
    inc     r9d
.pdone:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
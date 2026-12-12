; LeetCode 4135. Minimum Steps to Target Cell
; int minStepsToTarget(int **grid, int gridSize, int *gridColSize,
;                      int *target, int targetSize)
;
; 每个格子用 4 位掩码表示开放方向（1 上 2 右 4 下 8 左），相邻格子的公共边状态一致。
; 从网格外部穿过「朝外的开放方向」进入边界格子算 1 步，之后每移动一步算 1 步，
; 于是把所有可作为入口的边界格子当作距离 1 的多源起点做 BFS。
;
; System V AMD64 ABI: rdi = grid, esi = m, rdx = gridColSize, rcx = target

default rel

%define MAXN 100000

; 尝试把相邻格 eax 入队（距离 r15d）
%macro TRY_RELAX 0
    movsxd  rcx, eax
    lea     rdi, [rel dist]
    cmp     dword [rdi + rcx*4], -1
    jne     %%skip
    mov     dword [rdi + rcx*4], r15d
    lea     rdi, [rel queue]
    movsxd  rdx, r8d
    mov     dword [rdi + rdx*4], eax
    inc     r8d
%%skip:
%endmacro

section .bss
align 4
dist:  resd MAXN
queue: resd MAXN

section .text
global minStepsToTarget
minStepsToTarget:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    mov     rbx, rdi                ; grid
    mov     r12d, esi               ; m
    mov     r13d, dword [rdx]       ; n
    mov     r14d, dword [rcx]       ; tr
    mov     r15d, dword [rcx + 4]   ; tc

    mov     eax, r14d
    imul    eax, r13d
    add     eax, r15d
    mov     dword [rsp], eax        ; 目标格下标

    ; dist 全部置 -1
    lea     rdi, [rel dist]
    mov     ecx, r12d
    imul    ecx, r13d
    xor     eax, eax
.clear:
    cmp     eax, ecx
    jge     .clear_done
    mov     dword [rdi + rax*4], -1
    inc     eax
    jmp     .clear
.clear_done:

    ; 收集入口：边界上带朝外开放方向的格子，距离为 1
    xor     r8d, r8d                ; tail
    xor     r10d, r10d              ; r
.seed_r:
    cmp     r10d, r12d
    jge     .seed_done
    xor     r11d, r11d              ; c
.seed_c:
    cmp     r11d, r13d
    jge     .seed_row_next
    movsxd  rax, r10d
    mov     rax, qword [rbx + rax*8]
    movsxd  rcx, r11d
    mov     r14d, dword [rax + rcx*4]   ; v = grid[r][c]

    test    r10d, r10d
    jnz     .seed_right
    test    r14d, 1
    jnz     .seed_hit
.seed_right:
    lea     eax, [r13 - 1]
    cmp     r11d, eax
    jne     .seed_down
    test    r14d, 2
    jnz     .seed_hit
.seed_down:
    lea     eax, [r12 - 1]
    cmp     r10d, eax
    jne     .seed_left
    test    r14d, 4
    jnz     .seed_hit
.seed_left:
    test    r11d, r11d
    jnz     .seed_continue
    test    r14d, 8
    jz      .seed_continue
.seed_hit:
    mov     eax, r10d
    imul    eax, r13d
    add     eax, r11d                   ; idx = r * n + c
    movsxd  rcx, eax
    lea     rsi, [rel dist]
    mov     dword [rsi + rcx*4], 1
    lea     rdi, [rel queue]
    movsxd  rax, r8d
    mov     dword [rdi + rax*4], ecx
    inc     r8d
.seed_continue:
    inc     r11d
    jmp     .seed_c
.seed_row_next:
    inc     r10d
    jmp     .seed_r
.seed_done:

    ; 多源 BFS
    xor     r9d, r9d                ; head
.bfs:
    cmp     r9d, r8d
    jge     .bfs_done
    lea     rdi, [rel queue]
    movsxd  rax, r9d
    mov     ebp, dword [rdi + rax*4]    ; idx
    lea     rsi, [rel dist]
    movsxd  rcx, ebp
    mov     edx, dword [rsi + rcx*4]    ; d
    lea     r15d, [rdx + 1]             ; d + 1

    mov     eax, ebp
    xor     edx, edx
    div     r13d
    mov     r10d, eax                   ; r
    mov     r11d, edx                   ; c

    movsxd  rax, r10d
    mov     rax, qword [rbx + rax*8]
    movsxd  rcx, r11d
    mov     r14d, dword [rax + rcx*4]   ; v

    test    r14d, 1
    jz      .go_down
    test    r10d, r10d
    jz      .go_down
    mov     eax, ebp
    sub     eax, r13d
    TRY_RELAX
.go_down:
    test    r14d, 4
    jz      .go_left
    lea     eax, [r12 - 1]
    cmp     r10d, eax
    jge     .go_left
    mov     eax, ebp
    add     eax, r13d
    TRY_RELAX
.go_left:
    test    r14d, 8
    jz      .go_right
    test    r11d, r11d
    jz      .go_right
    mov     eax, ebp
    dec     eax
    TRY_RELAX
.go_right:
    test    r14d, 2
    jz      .bfs_next
    lea     eax, [r13 - 1]
    cmp     r11d, eax
    jge     .bfs_next
    mov     eax, ebp
    inc     eax
    TRY_RELAX
.bfs_next:
    inc     r9d
    jmp     .bfs
.bfs_done:
    lea     rsi, [rel dist]
    movsxd  rcx, dword [rsp]
    mov     eax, dword [rsi + rcx*4]

    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

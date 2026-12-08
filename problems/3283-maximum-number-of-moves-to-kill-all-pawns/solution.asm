; LeetCode 3283. Maximum Number of Moves to Kill All Pawns
; int maxMoves(int kx, int ky, int **positions, int positionsSize,
;              int *positionsColSize)
; 先对起点和每个兵做 BFS 求骑士最短距离，再按已吃兵数奇偶做位掩码极小极大 DP：
; Alice 最大化总步数，Bob 最小化。
;
; System V AMD64 ABI: edi = kx, esi = ky, rdx = positions,
;                     ecx = positionsSize, r8 = positionsColSize, 返回值 eax

default rel

section .bss
align 16
mt_ptsx:  resd 16
mt_ptsy:  resd 16
mt_dist:  resd 256
mt_vis:   resb 2601
mt_dgrid: resd 2601
mt_queue: resd 2601
mt_memo:  resd 524288
mt_s:     resd 1
mt_n:     resd 1
mt_nd:    resd 1
mt_full:  resd 1
mt_alice: resd 1

section .rodata
mt_dx:    db 1, 2, 2, 1, -1, -2, -2, -1
mt_dy:    db 2, 1, -1, -2, -2, -1, 1, 2

section .text

; BFS：edi = 源点编号，填充 mt_dist 的第 s 行
bfs:
    push    rbx
    push    rbp
    mov     dword [rel mt_s], edi
    lea     rdi, [rel mt_vis]
    xor     eax, eax
    mov     ecx, 2601
    rep stosb
    lea     r8, [rel mt_ptsx]
    lea     r9, [rel mt_ptsy]
    mov     eax, dword [rel mt_s]
    mov     ebx, dword [r8 + rax*4]
    mov     ebp, dword [r9 + rax*4]
    imul    eax, ebp, 51
    add     eax, ebx                ; 起点格子
    lea     rdi, [rel mt_queue]
    lea     rsi, [rel mt_vis]
    lea     r11, [rel mt_dgrid]
    mov     dword [rdi], eax
    mov     byte [rsi + rax], 1
    mov     dword [r11 + rax*4], 0
    xor     r8d, r8d                ; head
    mov     r9d, 1                  ; tail
.loop:
    cmp     r8d, r9d
    jge     .done
    movsxd  r10, dword [rdi + r8*4]
    inc     r8d
    mov     eax, r10d
    xor     edx, edx
    mov     ecx, 51
    div     ecx
    mov     ebx, eax                ; r
    mov     ebp, edx                ; c
    mov     eax, dword [r11 + r10*4]
    inc     eax
    mov     dword [rel mt_nd], eax
    xor     ecx, ecx
.mv:
    cmp     ecx, 8
    jge     .next_v
    lea     rax, [rel mt_dy]
    movsx   eax, byte [rax + rcx]
    add     eax, ebx
    cmp     eax, 0
    jl      .mv_next
    cmp     eax, 50
    jg      .mv_next
    lea     rdx, [rel mt_dx]
    movsx   edx, byte [rdx + rcx]
    add     edx, ebp
    cmp     edx, 0
    jl      .mv_next
    cmp     edx, 50
    jg      .mv_next
    imul    eax, eax, 51
    add     eax, edx
    cmp     byte [rsi + rax], 0
    jne     .mv_next
    mov     byte [rsi + rax], 1
    mov     edx, dword [rel mt_nd]
    mov     dword [r11 + rax*4], edx
    mov     dword [rdi + r9*4], eax
    inc     r9d
.mv_next:
    inc     ecx
    jmp     .mv
.next_v:
    jmp     .loop
.done:
    mov     eax, dword [rel mt_s]
    shl     eax, 4
    mov     esi, eax
    lea     rdi, [rel mt_dist]
    lea     r8, [rel mt_ptsx]
    lea     r9, [rel mt_ptsy]
    mov     edx, dword [rel mt_n]
    inc     edx
    xor     ecx, ecx
.fill:
    cmp     ecx, edx
    jge     .ret
    mov     eax, dword [r8 + rcx*4]
    mov     ebx, dword [r9 + rcx*4]
    imul    ebx, ebx, 51
    add     eax, ebx
    mov     eax, dword [r11 + rax*4]
    mov     ebx, esi
    add     ebx, ecx
    mov     dword [rdi + rbx*4], eax
    inc     ecx
    jmp     .fill
.ret:
    pop     rbp
    pop     rbx
    ret

global maxMoves
maxMoves:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12d, ecx               ; n
    test    r12d, r12d
    jg      .go
    xor     eax, eax
    jmp     .out

.go:
    lea     r8, [rel mt_ptsx]
    lea     r9, [rel mt_ptsy]
    mov     dword [r8], edi         ; 起点
    mov     dword [r9], esi
    xor     ecx, ecx
.fill_pts:
    cmp     ecx, r12d
    jge     .fill_done
    mov     rax, qword [rdx + rcx*8]
    mov     esi, dword [rax]
    mov     edi, dword [rax + 4]
    lea     r10d, [ecx + 1]
    mov     dword [r8 + r10*4], esi
    mov     dword [r9 + r10*4], edi
    inc     ecx
    jmp     .fill_pts
.fill_done:
    mov     dword [rel mt_n], r12d
    xor     ebx, ebx
.bfs_all:
    cmp     ebx, r12d
    jg      .dp_setup
    mov     edi, ebx
    call    bfs
    inc     ebx
    jmp     .bfs_all

.dp_setup:
    mov     eax, 1
    mov     ecx, r12d
    shl     eax, cl
    mov     dword [rel mt_full], eax
    lea     rdi, [rel mt_memo]
    xor     eax, eax
    mov     ecx, dword [rel mt_full]
    shl     ecx, 4
    rep stosd

    mov     r13d, dword [rel mt_full]
    sub     r13d, 2                 ; 全捕获状态（full-1）作为 0 基态保留
.mask_loop:
    cmp     r13d, -1
    jl      .dp_done
    ; popcount(mask) 奇偶 -> alice 标志（偶数时为 Alice）
    mov     eax, r13d
    xor     ecx, ecx
.popc:
    test    eax, eax
    jz      .popc_done
    mov     edx, eax
    and     edx, 1
    add     ecx, edx
    shr     eax, 1
    jmp     .popc
.popc_done:
    and     ecx, 1
    xor     ecx, 1
    mov     dword [rel mt_alice], ecx

    xor     r14d, r14d              ; cur
.cur_loop:
    cmp     r14d, r12d
    jg      .next_mask
    mov     r15d, 1000000000
    cmp     dword [rel mt_alice], 0
    je      .best_ready
    mov     r15d, -1000000000
.best_ready:
    xor     ebp, ebp
.p_loop:
    cmp     ebp, r12d
    jge     .p_done
    bt      r13d, ebp
    jc      .p_next
    mov     eax, r14d
    shl     eax, 4
    add     eax, ebp
    inc     eax
    lea     r8, [rel mt_dist]
    movsxd  rax, eax
    mov     edx, dword [r8 + rax*4]

    mov     eax, 1
    mov     ecx, ebp
    shl     eax, cl
    or      eax, r13d
    shl     eax, 4
    add     eax, ebp
    inc     eax
    lea     r8, [rel mt_memo]
    movsxd  rax, eax
    add     edx, dword [r8 + rax*4]

    cmp     dword [rel mt_alice], 0
    jne     .is_max
    cmp     edx, r15d
    jge     .p_next
    mov     r15d, edx
    jmp     .p_next
.is_max:
    cmp     edx, r15d
    jle     .p_next
    mov     r15d, edx
.p_next:
    inc     ebp
    jmp     .p_loop
.p_done:
    mov     eax, r13d
    shl     eax, 4
    add     eax, r14d
    lea     r8, [rel mt_memo]
    movsxd  rax, eax
    mov     dword [r8 + rax*4], r15d
    inc     r14d
    jmp     .cur_loop
.next_mask:
    dec     r13d
    jmp     .mask_loop
.dp_done:
    lea     r8, [rel mt_memo]
    mov     eax, dword [r8]
.out:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

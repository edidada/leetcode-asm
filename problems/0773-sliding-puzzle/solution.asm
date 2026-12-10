; LeetCode 773. Sliding Puzzle
; int slidingPuzzle(int **board, int boardSize, int *boardColSize)
;
; 2x3 棋盘用 6 进制整数编码（第 i 位 = 格子 i 的数字），状态总数 6^6 = 46656。
; BFS 到目标 7465（[1,2,3,4,5,0]）。一次移动是把 0 与相邻格互换：
; 新状态 = v + digit(p) * (6^z - 6^p)，z 是 0 的位置。

default rel
%define NSTAT 46656

section .bss
align 4
g_dist: resd NSTAT
g_q:    resd 900
g_pow:  resd 6
g_head: resd 1
g_tail: resd 1
g_z:    resd 1
g_cur:  resd 1

section .text
global slidingPuzzle
slidingPuzzle:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, [rdi]
    mov     rbp, [rdi + 8]

    lea     rsi, [rel g_pow]
    mov     dword [rsi], 1
    mov     dword [rsi + 4], 6
    mov     dword [rsi + 8], 36
    mov     dword [rsi + 12], 216
    mov     dword [rsi + 16], 1296
    mov     dword [rsi + 20], 7776

    mov     eax, [rbp + 8]
    imul    eax, 7776
    mov     ecx, [rbp + 4]
    imul    ecx, 1296
    add     eax, ecx
    mov     ecx, [rbp]
    imul    ecx, 216
    add     eax, ecx
    mov     ecx, [rbx + 8]
    imul    ecx, 36
    add     eax, ecx
    mov     ecx, [rbx + 4]
    imul    ecx, 6
    add     eax, ecx
    add     eax, [rbx]
    mov     r12d, eax
    lea     rbx, [rel g_pow]
    mov     r13d, 7465

    lea     rdi, [rel g_dist]
    mov     eax, -1
    mov     ecx, NSTAT
    rep     stosd

    lea     rsi, [rel g_dist]
    movsxd  rax, r12d
    mov     dword [rsi + rax*4], 0
    lea     rsi, [rel g_q]
    mov     [rsi], r12d
    mov     dword [rel g_head], 0
    mov     dword [rel g_tail], 1

.bfs:
    mov     eax, [rel g_head]
    cmp     eax, [rel g_tail]
    jge     .nosol
    lea     rsi, [rel g_q]
    movsxd  rcx, eax
    mov     eax, [rsi + rcx*4]
    mov     [rel g_cur], eax
    inc     dword [rel g_head]
    cmp     eax, r13d
    je      .found

    ; 求 0 的位置
    mov     eax, [rel g_cur]
    xor     ecx, ecx
    mov     edi, 6
.findz:
    xor     edx, edx
    div     edi
    test    edx, edx
    jz      .zgot
    inc     ecx
    jmp     .findz
.zgot:
    cmp     ecx, 5
    ja      .bfs                    ; 非法状态直接跳过
    mov     [rel g_z], ecx

    ; 行列
    mov     eax, ecx
    xor     edx, edx
    mov     esi, 3
    div     esi
    mov     r15d, eax               ; row
    mov     r14d, edx               ; col

    xor     ebp, ebp
.kloop:
    cmp     ebp, 4
    jge     .bfs
    mov     r10d, [rel g_z]
    cmp     ebp, 0
    je      .up
    cmp     ebp, 1
    je      .down
    cmp     ebp, 2
    je      .left
    ; 右
    cmp     r14d, 2
    jae     .knext
    inc     r10d
    jmp     .havep
.up:
    test    r15d, r15d
    jz      .knext
    sub     r10d, 3
    jmp     .havep
.down:
    cmp     r15d, 1
    jae     .knext
    add     r10d, 3
    jmp     .havep
.left:
    test    r14d, r14d
    jz      .knext
    dec     r10d
.havep:
    ; digit(p)
    mov     eax, [rel g_cur]
    xor     edx, edx
    mov     ecx, r10d
    mov     esi, [rbx + rcx*4]
    div     esi
    xor     edx, edx
    mov     esi, 6
    div     esi
    mov     r11d, edx

    ; newv
    mov     ecx, r10d
    mov     eax, [rbx + rcx*4]      ; 6^p
    mov     ecx, [rel g_z]
    mov     edx, [rbx + rcx*4]      ; 6^z
    sub     edx, eax
    imul    edx, r11d
    add     edx, [rel g_cur]
    mov     r10d, edx

    lea     rsi, [rel g_dist]
    movsxd  rax, r10d
    cmp     dword [rsi + rax*4], -1
    jne     .knext
    lea     rdi, [rel g_dist]
    mov     ecx, [rel g_cur]
    movsxd  rcx, ecx
    mov     edx, [rdi + rcx*4]
    inc     edx
    mov     [rsi + rax*4], edx
    lea     rdi, [rel g_q]
    mov     ecx, [rel g_tail]
    movsxd  rcx, ecx
    mov     [rdi + rcx*4], r10d
    inc     dword [rel g_tail]
.knext:
    inc     ebp
    jmp     .kloop

.found:
    lea     rsi, [rel g_dist]
    mov     ecx, [rel g_cur]
    movsxd  rcx, ecx
    mov     eax, [rsi + rcx*4]
    jmp     .out
.nosol:
    mov     eax, -1
.out:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
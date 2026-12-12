; LeetCode 1284. Minimum Number of Flips to Convert Binary Matrix to Zero Matrix
; int minFlips(int** mat, int matSize, int* matColSize)
;
; 状态压成 n*m 位整数，每次翻转某格会同时翻转它和上下左右的邻居。
; 从初始状态 BFS 到全 0，最多 512 个状态。

section .bss
align 16
dist84: resd 512
q84:    resd 512
mask84: resd 9

section .text
global minFlips
minFlips:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    mov     rbx, rdi
    mov     r12d, esi                 ; rows
    mov     r13d, [rdx]               ; cols
    mov     eax, r12d
    imul    eax, r13d
    mov     [rsp], eax                ; 总格数

    ; 初始状态
    xor     r14d, r14d                ; 状态
    xor     ecx, ecx                  ; r
.sr:
    cmp     ecx, r12d
    jge     .bm
    mov     rax, [rbx + rcx*8]
    xor     edx, edx                  ; c
.sc:
    cmp     edx, r13d
    jge     .srn
    cmp     dword [rax + rdx*4], 0
    je      .scn
    mov     r8d, ecx
    imul    r8d, r13d
    add     r8d, edx
    bts     r14d, r8d
.scn:
    inc     edx
    jmp     .sc
.srn:
    inc     ecx
    jmp     .sr

.bm:
    ; 每个格子的翻转掩码
    lea     r15, [rel mask84]
    xor     ecx, ecx                  ; r
.bmr:
    cmp     ecx, r12d
    jge     .bfs
    xor     edx, edx                  ; c
.bmc:
    cmp     edx, r13d
    jge     .bmrn
    mov     r9d, ecx
    imul    r9d, r13d
    add     r9d, edx                  ; idx = r*cols + c
    xor     r8d, r8d
    bts     r8d, r9d                  ; 自身
    test    ecx, ecx
    jz      .noup
    mov     r10d, r9d
    sub     r10d, r13d
    bts     r8d, r10d                 ; 上
.noup:
    mov     r10d, ecx
    inc     r10d
    cmp     r10d, r12d
    jge     .nodn
    mov     r10d, r9d
    add     r10d, r13d
    bts     r8d, r10d                 ; 下
.nodn:
    test    edx, edx
    jz      .nolf
    mov     r10d, r9d
    dec     r10d
    bts     r8d, r10d                 ; 左
.nolf:
    mov     r10d, edx
    inc     r10d
    cmp     r10d, r13d
    jge     .nort
    mov     r10d, r9d
    inc     r10d
    bts     r8d, r10d                 ; 右
.nort:
    mov     [r15 + r9*4], r8d
    inc     edx
    jmp     .bmc
.bmrn:
    inc     ecx
    jmp     .bmr
.bfs:
    lea     r8, [rel dist84]
    mov     ecx, 512
    mov     eax, -1
    mov     rdi, r8
    rep stosd
    lea     r8, [rel dist84]
    lea     r9, [rel q84]
    movsxd  rax, r14d
    mov     dword [r8 + rax*4], 0
    mov     [r9], r14d
    mov     r10d, 1                   ; 队列长度
    xor     r11d, r11d                ; 头
.ql:
    cmp     r11d, r10d
    jge     .fail
    mov     ecx, [r9 + r11*4]
    inc     r11d
    movsxd  rax, ecx
    mov     edx, [r8 + rax*4]         ; 当前距离
    test    ecx, ecx
    jz      .ok
    xor     esi, esi
.nl:
    cmp     esi, [rsp]
    jge     .ql
    lea     r15, [rel mask84]
    mov     eax, [r15 + rsi*4]
    xor     eax, ecx                  ; 新状态
    movsxd  rdi, eax
    cmp     dword [r8 + rdi*4], -1
    jne     .nn
    lea     ebx, [rdx+1]
    mov     [r8 + rdi*4], ebx
    mov     [r9 + r10*4], eax
    inc     r10d
.nn:
    inc     esi
    jmp     .nl
.ok:
    mov     eax, edx
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret
.fail:
    mov     eax, -1
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
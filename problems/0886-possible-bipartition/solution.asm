; LeetCode 886. Possible Bipartition
; bool possibleBipartition(int n, int** dislikes, int dislikesSize, int* dislikesColSize)
;
; 邻接表建无向图，逐点 BFS 二染色；相邻点同色即不可能。

%define MAXN 1001
%define MAXE 20000

section .bss
align 4
head:  resd MAXN
enxt:  resd MAXE
eto:   resd MAXE
color: resd MAXN
queue: resd MAXN

section .text
global possibleBipartition
possibleBipartition:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rsi           ; dislikes
    mov     r12d, edi          ; n
    mov     r13d, edx          ; dislikesSize

    lea     rdi, [rel head]
    lea     rsi, [rel color]
    mov     ecx, r12d
    inc     ecx
    mov     eax, -1
.idx:
    test    ecx, ecx
    jz      .ixd
    mov     [rdi], eax
    mov     dword [rsi], 0
    add     rdi, 4
    add     rsi, 4
    dec     ecx
    jmp     .idx
.ixd:
    lea     r14, [rel enxt]
    lea     r15, [rel eto]
    xor     ebp, ebp
    xor     ecx, ecx
.edge:
    cmp     ecx, r13d
    jge     .edged
    movsxd  rax, ecx
    mov     rsi, [rbx + rax*8]
    mov     r8d, [rsi]         ; u
    mov     r9d, [rsi + 4]     ; v
    lea     rdi, [rel head]
    ; u -> v
    movsxd  rax, r8d
    mov     edx, [rdi + rax*4]
    mov     eax, ebp
    mov     [r14 + rax*4], edx
    mov     [r15 + rax*4], r9d
    movsxd  rax, r8d
    mov     [rdi + rax*4], ebp
    inc     ebp
    ; v -> u
    movsxd  rax, r9d
    mov     edx, [rdi + rax*4]
    mov     eax, ebp
    mov     [r14 + rax*4], edx
    mov     [r15 + rax*4], r8d
    movsxd  rax, r9d
    mov     [rdi + rax*4], ebp
    inc     ebp
    inc     ecx
    jmp     .edge
.edged:
    mov     r13d, 1
.node:
    cmp     r13d, r12d
    jg      .yes
    lea     rdi, [rel color]
    movsxd  rax, r13d
    cmp     dword [rdi + rax*4], 0
    jne     .nextnode
    mov     dword [rdi + rax*4], 1
    lea     rsi, [rel queue]
    mov     [rsi], r13d
    mov     r9d, 1             ; 队尾
    xor     r10d, r10d         ; 队头
.bfs:
    cmp     r10d, r9d
    jge     .nextnode
    movsxd  rax, r10d
    mov     r11d, [rsi + rax*4] ; u
    inc     r10d
    lea     rdi, [rel head]
    movsxd  rax, r11d
    mov     edx, [rdi + rax*4]
.ne:
    cmp     edx, -1
    je      .bfs
    lea     r8, [rel eto]
    movsxd  rax, edx
    mov     ecx, [r8 + rax*4]   ; v
    lea     r8, [rel enxt]
    movsxd  rax, edx
    mov     edx, [r8 + rax*4]   ; 游标前进
    lea     rdi, [rel color]
    movsxd  rax, ecx
    mov     r8d, [rdi + rax*4]  ; color[v]
    test    r8d, r8d
    jnz     .chk
    movsxd  rax, r11d
    mov     eax, [rdi + rax*4]  ; color[u]
    mov     r8d, 3
    sub     r8d, eax            ; 3 - color[u]
    movsxd  rax, ecx
    mov     [rdi + rax*4], r8d
    movsxd  rax, r9d
    mov     [rsi + rax*4], ecx
    inc     r9d
    jmp     .ne
.chk:
    movsxd  rax, r11d
    mov     eax, [rdi + rax*4]
    cmp     r8d, eax
    je      .no
    jmp     .ne
.nextnode:
    inc     r13d
    jmp     .node
.yes:
    mov     eax, 1
    jmp     .out
.no:
    xor     eax, eax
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
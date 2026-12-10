; LeetCode 1334. Find the City With the Smallest Number of Neighbors at a Threshold Distance
; int findTheCity(int n, int** edges, int edgesSize, int* edgesColSize, int distanceThreshold)
;
; Floyd-Warshall 求全源最短路，然后统计每个城市在阈值内的可达城市数，
; 取最小者；并列时取编号最大的城市。

%define INF 1000000000

section .bss
align 16
d34: resd 10000

section .text
global findTheCity
findTheCity:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    mov     r12d, edi                 ; n
    mov     rbx, rsi                  ; edges
    mov     r13d, edx                 ; edgesSize
    mov     r14d, r8d                 ; threshold
    lea     r15, [rel d34]

    mov     eax, r12d
    imul    eax, r12d
    mov     [rsp+16], eax             ; n*n

    ; 初始化
    xor     ecx, ecx
.ii:
    cmp     ecx, [rsp+16]
    jge     .ie
    mov     dword [r15 + rcx*4], INF
    inc     ecx
    jmp     .ii
.ie:
    xor     ecx, ecx
.id:
    cmp     ecx, r12d
    jge     .ed
    mov     eax, ecx
    imul    eax, r12d
    add     eax, ecx
    movsxd  rax, eax
    mov     dword [r15 + rax*4], 0
    inc     ecx
    jmp     .id
.ed:
    xor     ecx, ecx
.el:
    cmp     ecx, r13d
    jge     .fl
    mov     rax, [rbx + rcx*8]
    mov     r8d, [rax]                ; u
    mov     r9d, [rax + 4]            ; v
    mov     r10d, [rax + 8]           ; w
    mov     eax, r8d
    imul    eax, r12d
    add     eax, r9d
    movsxd  rax, eax
    cmp     r10d, [r15 + rax*4]
    jge     .e1
    mov     [r15 + rax*4], r10d
.e1:
    mov     eax, r9d
    imul    eax, r12d
    add     eax, r8d
    movsxd  rax, eax
    cmp     r10d, [r15 + rax*4]
    jge     .en
    mov     [r15 + rax*4], r10d
.en:
    inc     ecx
    jmp     .el

.fl:
    xor     ecx, ecx                  ; k
.fk:
    cmp     ecx, r12d
    jge     .fd
    xor     edx, edx                  ; i
.fi:
    cmp     edx, r12d
    jge     .fkn
    mov     eax, edx
    imul    eax, r12d
    add     eax, ecx
    movsxd  rax, eax
    mov     r8d, [r15 + rax*4]        ; d[i][k]
    cmp     r8d, INF
    jge     .fin
    mov     r9d, ecx
    imul    r9d, r12d                 ; k*n
    mov     eax, edx
    imul    eax, r12d                 ; i*n
    mov     [rsp], eax
    xor     esi, esi                  ; j
.fj:
    cmp     esi, r12d
    jge     .fin
    mov     eax, r9d
    add     eax, esi
    movsxd  rax, eax
    mov     r10d, [r15 + rax*4]       ; d[k][j]
    cmp     r10d, INF
    jge     .fjn
    add     r10d, r8d
    mov     eax, [rsp]
    add     eax, esi
    movsxd  rax, eax
    cmp     r10d, [r15 + rax*4]
    jge     .fjn
    mov     [r15 + rax*4], r10d
.fjn:
    inc     esi
    jmp     .fj
.fin:
    inc     edx
    jmp     .fi
.fkn:
    inc     ecx
    jmp     .fk

.fd:
    mov     r8d, 0x7ffffff0           ; 最少邻居数
    xor     r9d, r9d                  ; 答案城市
    xor     edx, edx                  ; i
.cl:
    cmp     edx, r12d
    jge     .cd
    xor     esi, esi                  ; 计数
    mov     eax, edx
    imul    eax, r12d
    mov     [rsp], eax
    xor     ecx, ecx                  ; j
.cj:
    cmp     ecx, r12d
    jge     .cjn
    cmp     ecx, edx
    je      .cjnn
    mov     eax, [rsp]
    add     eax, ecx
    movsxd  rax, eax
    mov     eax, [r15 + rax*4]
    cmp     eax, r14d
    jg      .cjnn
    inc     esi
.cjnn:
    inc     ecx
    jmp     .cj
.cjn:
    cmp     esi, r8d
    jg      .cln
    mov     r8d, esi
    mov     r9d, edx                  ; 小于等于都更新 => 并列取最大编号
.cln:
    inc     edx
    jmp     .cl
.cd:
    mov     eax, r9d
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
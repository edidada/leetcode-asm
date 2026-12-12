; LeetCode 1514. Path with Maximum Probability
; double maxProbability(int n, int** edges, int edgesSize, int* edgesColSize,
;                       double* succProb, int succProbSize, int start_node, int end_node)
;
; 建无向图后用 SPFA 做"最大乘积"松弛。

section .bss
head1514: resd 10005
 to1514:  resd 40005
 nxt1514: resd 40005
 prob1514: resq 40005
dist1514: resq 10005
 inq1514: resb 10005
  q1514:  resd 40005

section .text
global maxProbability
maxProbability:
    push    rbp
    mov     rbp, rsp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 64

    mov     [rsp], edi               ; n
    mov     [rsp+8], rsi             ; edges
    mov     [rsp+16], edx            ; edgesSize
    mov     [rsp+24], r8             ; succProb
    mov     eax, [rbp+16]            ; start
    mov     [rsp+32], eax
    mov     eax, [rbp+24]            ; end
    mov     [rsp+36], eax

    lea     rbx, [rel head1514]
    lea     r12, [rel to1514]
    lea     r13, [rel nxt1514]
    lea     r14, [rel prob1514]
    lea     r15, [rel dist1514]

    xor     ecx, ecx
.ih:
    cmp     ecx, [rsp]
    jge     .ihd
    movsxd  rax, ecx
    mov     dword [rbx + rax*4], -1
    inc     ecx
    jmp     .ih
.ihd:
    xor     ecx, ecx
.eb:
    cmp     ecx, [rsp+16]
    jge     .ebd
    mov     rsi, [rsp+8]
    movsxd  rax, ecx
    mov     rsi, [rsi + rax*8]
    mov     eax, [rsi]               ; u
    mov     edx, [rsi+4]             ; v
    mov     r8, [rsp+24]
    movsxd  r9, ecx
    movsd   xmm0, [r8 + r9*8]        ; p
    mov     r10d, ecx
    add     r10d, r10d               ; 2i
    ; u -> v
    movsxd  r9, r10d
    mov     [r12 + r9*4], edx
    movsd   [r14 + r9*8], xmm0
    movsxd  rax, eax
    mov     r11d, [rbx + rax*4]
    mov     [r13 + r9*4], r11d
    mov     [rbx + rax*4], r10d
    ; v -> u
    inc     r10d
    movsxd  r9, r10d
    mov     eax, [rsi]
    mov     [r12 + r9*4], eax
    movsd   [r14 + r9*8], xmm0
    movsxd  rdx, edx
    mov     r11d, [rbx + rdx*4]
    mov     [r13 + r9*4], r11d
    mov     [rbx + rdx*4], r10d
    inc     ecx
    jmp     .eb
.ebd:
    ; 初始化
    lea     rdi, [rel inq1514]
    xor     eax, eax
    mov     ecx, [rsp]
    inc     ecx
.zi:
    test    ecx, ecx
    jz      .zid
    dec     ecx
    movsxd  rdx, ecx
    mov     byte [rdi + rdx], 0
    mov     qword [r15 + rdx*8], 0
    jmp     .zi
.zid:
    mov     eax, [rsp+32]
    movsxd  rax, eax
    mov     rdx, 0x3FF0000000000000
    mov     qword [r15 + rax*8], rdx
    mov     byte [rdi + rax], 1
    lea     r10, [rel q1514]
    mov     [r10], eax
    mov     dword [rsp+40], 1        ; tail
    mov     dword [rsp+44], 0        ; head
.sp:
    mov     eax, [rsp+44]
    cmp     eax, [rsp+40]
    jge     .spd
    lea     r10, [rel q1514]
    movsxd  rax, eax
    mov     r8d, [r10 + rax*4]       ; u
    inc     dword [rsp+44]
    movsxd  rax, r8d
    mov     byte [rdi + rax], 0
    mov     r9d, [rbx + rax*4]       ; e
.el:
    cmp     r9d, -1
    je      .sp
    movsxd  rax, r9d
    mov     r11d, [r12 + rax*4]      ; v
    movsxd  rdx, r8d
    movsd   xmm0, [r15 + rdx*8]      ; dist[u]
    mulsd   xmm0, [r14 + rax*8]      ; dist[u] * p
    movsxd  rdx, r11d
    movsd   xmm1, [r15 + rdx*8]      ; dist[v]
    ucomisd xmm0, xmm1
    jbe     .en
    movsd   [r15 + rdx*8], xmm0
    cmp     byte [rdi + rdx], 0
    jne     .en
    mov     byte [rdi + rdx], 1
    mov     eax, [rsp+40]
    lea     r10, [rel q1514]
    movsxd  rcx, eax
    mov     [r10 + rcx*4], r11d
    inc     dword [rsp+40]
.en:
    movsxd  rax, r9d
    mov     r9d, [r13 + rax*4]
    jmp     .el
.spd:
    mov     eax, [rsp+36]
    movsxd  rax, eax
    movsd   xmm0, [r15 + rax*8]
    add     rsp, 64
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

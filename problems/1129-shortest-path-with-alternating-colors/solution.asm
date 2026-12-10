; LeetCode 1129. Shortest Path with Alternating Colors
; int* shortestAlternatingPaths(int n, int** redEdges, int redSize, int* redCol,
;                              int** blueEdges, int blueSize, int* blueCol, int* returnSize)
;
; 状态是 (节点, 最后一条边的颜色)，用两种颜色的邻接矩阵做 BFS。

extern malloc

section .bss
align 8
sap_red:  resb 10005
sap_blue: resb 10005
sap_dist: resd 205
sap_q:    resd 405

section .text
global shortestAlternatingPaths
shortestAlternatingPaths:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 56

    mov     r12d, edi
    mov     r10, [rsp + 120]          ; 第 8 个参数 returnSize
    mov     [rsp], rsi                ; redEdges
    mov     [rsp + 8], edx            ; redSize
    mov     [rsp + 16], r8            ; blueEdges
    mov     [rsp + 24], r9d           ; blueSize
    mov     [rsp + 32], r10           ; returnSize

    lea     rbx, [rel sap_red]
    mov     ecx, 10005
    xor     eax, eax
    mov     rdi, rbx
    rep stosb
    lea     rbp, [rel sap_blue]
    mov     ecx, 10005
    xor     eax, eax
    mov     rdi, rbp
    rep stosb

    ; 红色邻接矩阵
    mov     rsi, [rsp]
    mov     ecx, [rsp + 8]
    xor     edx, edx
.r1:
    cmp     edx, ecx
    jge     .r1d
    movsxd  rax, edx
    mov     r8, [rsi + rax*8]
    mov     eax, [r8]
    imul    eax, r12d
    add     eax, [r8 + 4]
    cdqe
    mov     byte [rbx + rax], 1
    inc     edx
    jmp     .r1
.r1d:
    ; 蓝色邻接矩阵
    mov     rsi, [rsp + 16]
    mov     ecx, [rsp + 24]
    xor     edx, edx
.b1:
    cmp     edx, ecx
    jge     .b1d
    movsxd  rax, edx
    mov     r8, [rsi + rax*8]
    mov     eax, [r8]
    imul    eax, r12d
    add     eax, [r8 + 4]
    cdqe
    mov     byte [rbp + rax], 1
    inc     edx
    jmp     .b1
.b1d:
    ; dist[2n] = -1
    lea     r13, [rel sap_dist]
    mov     eax, r12d
    add     eax, eax
    mov     ecx, eax
    mov     eax, -1
    mov     rdi, r13
    rep stosd

    mov     dword [r13], 0
    mov     dword [r13 + 4], 0
    lea     r14, [rel sap_q]
    mov     dword [r14], 0
    mov     dword [r14 + 4], 1
    xor     r15d, r15d
    mov     dword [rsp + 40], 2       ; tail

.bfs:
    mov     eax, [rsp + 40]
    cmp     r15d, eax
    jge     .bfsd
    movsxd  rax, r15d
    mov     eax, [r14 + rax*4]        ; state
    mov     r11d, eax
    shr     r11d, 1                   ; v
    and     eax, 1
    mov     ecx, eax
    xor     ecx, 1                    ; nc
    test    ecx, ecx
    jz      .red
    mov     r9, rbp
    jmp     .mat
.red:
    mov     r9, rbx
.mat:
    movsxd  rax, r15d
    mov     eax, [r14 + rax*4]
    movsxd  r10, eax
    mov     r10d, [r13 + r10*4]       ; dist[state]
    xor     r8d, r8d
.nb:
    cmp     r8d, r12d
    jge     .nbd
    mov     eax, r11d
    imul    eax, r12d
    add     eax, r8d
    cdqe
    cmp     byte [r9 + rax], 0
    je      .nbn
    mov     eax, r8d
    add     eax, eax
    add     eax, ecx
    movsxd  rdx, eax
    cmp     dword [r13 + rdx*4], -1
    jne     .nbn
    lea     edx, [r10d + 1]
    movsxd  rsi, eax
    mov     [r13 + rsi*4], edx
    mov     edx, [rsp + 40]
    movsxd  rsi, edx
    mov     [r14 + rsi*4], eax
    inc     edx
    mov     [rsp + 40], edx
.nbn:
    inc     r8d
    jmp     .nb
.nbd:
    inc     r15d
    jmp     .bfs
.bfsd:
    mov     edi, r12d
    shl     edi, 2
    call    malloc wrt ..plt
    mov     r15, rax
    xor     ebp, ebp
.ans:
    cmp     ebp, r12d
    jge     .ansd
    mov     eax, ebp
    add     eax, eax
    cdqe
    mov     ecx, [r13 + rax*4]
    mov     edx, [r13 + rax*4 + 4]
    cmp     ecx, -1
    jne     .c1
    mov     ecx, edx
    jmp     .c2
.c1:
    cmp     edx, -1
    je      .c2
    cmp     edx, ecx
    jge     .c2
    mov     ecx, edx
.c2:
    movsxd  rax, ebp
    mov     [r15 + rax*4], ecx
    inc     ebp
    jmp     .ans
.ansd:
    mov     rax, [rsp + 32]
    mov     [rax], r12d
    mov     rax, r15
    add     rsp, 56
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
; LeetCode 1761. Minimum Degree of a Connected Trio in a Graph
; int minTrioDegree(int n, int **edges, int edgesSize, int *edgesColSize)
; 用邻接矩阵记录无向边并统计每个点的度数。枚举 i < j < k，
; 若三者两两相连，则删除这三条内部边后的度数和为 deg[i]+deg[j]+deg[k]-6。
;
; System V AMD64 ABI: edi = n, rsi = edges, edx = edgesSize,
;                     rcx = edgesColSize, 返回值 eax

default rel

section .bss
align 4
trio_adj:
    resb 160000                     ; n * n，n <= 400
align 4
trio_deg:
    resd 400

section .text
global minTrioDegree
minTrioDegree:
    push    rbx
    lea     r8, [rel trio_adj]
    lea     r9, [rel trio_deg]

    ; 清空邻接矩阵
    mov     eax, edi
    imul    eax, edi                ; n * n
    xor     ecx, ecx
.zero_adj:
    cmp     ecx, eax
    jge     .zero_deg_init
    mov     byte [r8 + rcx], 0
    inc     ecx
    jmp     .zero_adj

.zero_deg_init:
    xor     ecx, ecx
.zero_deg:
    cmp     ecx, edi
    jge     .build_init
    mov     dword [r9 + rcx*4], 0
    inc     ecx
    jmp     .zero_deg

.build_init:
    xor     ecx, ecx
.edge_loop:
    cmp     ecx, edx
    jge     .trio_init
    mov     rax, qword [rsi + rcx*8]
    mov     r10d, dword [rax]       ; u
    mov     r11d, dword [rax + 4]   ; v
    dec     r10d
    dec     r11d

    mov     eax, r10d
    imul    eax, edi
    add     eax, r11d
    mov     byte [r8 + rax], 1

    mov     eax, r11d
    imul    eax, edi
    add     eax, r10d
    mov     byte [r8 + rax], 1

    inc     dword [r9 + r10*4]
    inc     dword [r9 + r11*4]
    inc     ecx
    jmp     .edge_loop

.trio_init:
    xor     r10d, r10d              ; i
    mov     r11d, 0x7fffffff        ; best

.trio_i:
    cmp     r10d, edi
    jge     .trio_done
    mov     eax, r10d
    inc     eax                     ; j = i + 1

.trio_j:
    cmp     eax, edi
    jge     .next_i

    ; adj[i][j] ?
    mov     ecx, r10d
    imul    ecx, edi
    add     ecx, eax
    cmp     byte [r8 + rcx], 0
    je      .next_j

    lea     ebx, [rax + 1]          ; k = j + 1

.trio_k:
    cmp     ebx, edi
    jge     .next_j

    ; adj[i][k] ?
    mov     ecx, r10d
    imul    ecx, edi
    add     ecx, ebx
    cmp     byte [r8 + rcx], 0
    je      .next_k

    ; adj[j][k] ?
    mov     ecx, eax
    imul    ecx, edi
    add     ecx, ebx
    cmp     byte [r8 + rcx], 0
    je      .next_k

    mov     ecx, dword [r9 + r10*4]
    add     ecx, dword [r9 + rax*4]
    add     ecx, dword [r9 + rbx*4]
    sub     ecx, 6
    cmp     ecx, r11d
    jge     .next_k
    mov     r11d, ecx

.next_k:
    inc     ebx
    jmp     .trio_k

.next_j:
    inc     eax
    jmp     .trio_j

.next_i:
    inc     r10d
    jmp     .trio_i

.trio_done:
    cmp     r11d, 0x7fffffff
    jne     .ret
    mov     r11d, -1
.ret:
    mov     eax, r11d
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

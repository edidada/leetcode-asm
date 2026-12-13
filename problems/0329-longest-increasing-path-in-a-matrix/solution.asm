; LeetCode 329. Longest Increasing Path in a Matrix
; int longestIncreasingPath(int **matrix, int matrixSize, int *matrixColSize)
;
; 记忆化 DFS：memo[i][j] 存从该格出发的最长递增路径长度，四方向取最大再加一。

default rel

section .data
align 4
di329: dd 1, -1, 0, 0
dj329: dd 0, 0, 1, -1

section .bss
align 8
memo329:  resd 40005
g329_mat: resq 1
g329_m:   resd 1
g329_n:   resd 1
g329_i:   resd 1
g329_j:   resd 1
g329_b:   resd 1

section .text

global longestIncreasingPath
longestIncreasingPath:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     [g329_mat], rdi
    mov     [g329_m], esi
    mov     eax, [rdx]
    mov     [g329_n], eax

    lea     rbx, [rel memo329]
    xor     ecx, ecx
    mov     edx, [g329_m]
    imul    edx, [g329_n]
.z:
    cmp     ecx, edx
    jge     .z_done
    mov     dword [rbx + rcx*4], 0
    inc     ecx
    jmp     .z
.z_done:
    mov     dword [g329_b], 0
    mov     dword [g329_i], 0
.i:
    mov     eax, [g329_i]
    cmp     eax, [g329_m]
    jge     .i_done
    mov     dword [g329_j], 0
.j:
    mov     eax, [g329_j]
    cmp     eax, [g329_n]
    jge     .j_done
    mov     edi, [g329_i]
    mov     esi, [g329_j]
    call    .dfs
    cmp     eax, [g329_b]
    jle     .j_next
    mov     [g329_b], eax
.j_next:
    inc     dword [g329_j]
    jmp     .j
.j_done:
    inc     dword [g329_i]
    jmp     .i
.i_done:
    mov     eax, [g329_b]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

.dfs:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    mov     r13d, edi
    mov     r14d, esi
    mov     eax, [g329_n]
    mov     ecx, r13d
    imul    ecx, eax
    add     ecx, r14d
    mov     r12d, ecx
    lea     rbx, [rel memo329]
    mov     eax, [rbx + r12*4]
    test    eax, eax
    jnz     .ret

    mov     ebp, 1
    mov     dword [rsp], 0
.dloop:
    mov     eax, [rsp]
    cmp     eax, 4
    jge     .store
    lea     rcx, [rel di329]
    mov     edx, [rcx + rax*4]
    add     edx, r13d
    lea     rcx, [rel dj329]
    mov     ecx, [rcx + rax*4]
    add     ecx, r14d
    mov     [rsp + 4], edx
    mov     [rsp + 8], ecx
    cmp     edx, 0
    jl      .dnext
    cmp     ecx, 0
    jl      .dnext
    cmp     edx, [g329_m]
    jge     .dnext
    cmp     ecx, [g329_n]
    jge     .dnext
    mov     rax, [g329_mat]
    movsxd  r8, r13d
    mov     r8, [rax + r8*8]
    mov     r9d, [r8 + r14*4]
    movsxd  r10, edx
    mov     r10, [rax + r10*8]
    movsxd  r11, ecx
    mov     r11d, [r10 + r11*4]
    cmp     r11d, r9d
    jle     .dnext
    mov     edi, [rsp + 4]
    mov     esi, [rsp + 8]
    call    .dfs
    inc     eax
    cmp     eax, ebp
    jle     .dnext
    mov     ebp, eax
.dnext:
    inc     dword [rsp]
    jmp     .dloop
.store:
    mov     [rbx + r12*4], ebp
    mov     eax, ebp
.ret:
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
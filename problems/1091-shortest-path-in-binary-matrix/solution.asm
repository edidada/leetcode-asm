; LeetCode 1091. Shortest Path in Binary Matrix
; int shortestPathBinaryMatrix(int** grid, int gridSize, int* gridColSize)
;
; 从 (0,0) 出发做八方向 BFS，队列里存打包后的 r*cols+c，dist 数组记录步数。

section .bss
align 4
sp_queue: resd 10005
sp_dist:  resd 10005

section .text
global shortestPathBinaryMatrix
shortestPathBinaryMatrix:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, [rdx]
    mov     eax, r12d
    imul    eax, r13d
    mov     [rsp + 0], eax
    dec     eax
    mov     [rsp + 32], eax

    mov     rax, rbx
    mov     rsi, [rbx]
    cmp     dword [rsi], 0
    jne     .bad
    mov     ecx, r12d
    dec     ecx
    movsxd  rcx, ecx
    mov     rdi, [rax + rcx*8]
    movsxd  rcx, r13d
    dec     rcx
    cmp     dword [rdi + rcx*4], 0
    jne     .bad

    lea     rdi, [rel sp_dist]
    mov     eax, -1
    mov     ecx, [rsp + 0]
    rep stosd

    lea     r14, [rel sp_queue]
    lea     r15, [rel sp_dist]
    mov     dword [r14], 0
    mov     dword [r15], 1
    mov     r8d, 0
    mov     r9d, 1
.bfs:
    cmp     r8d, r9d
    jge     .bad
    movsxd  rax, r8d
    mov     eax, [r14 + rax*4]
    inc     r8d
    mov     [rsp + 8], eax
    mov     ebp, eax
    xor     edx, edx
    mov     eax, ebp
    div     r13d
    mov     [rsp + 16], eax
    mov     [rsp + 20], edx
    movsxd  rcx, ebp
    mov     r10d, [r15 + rcx*4]
    inc     r10d
    mov     [rsp + 24], r10d
    cmp     ebp, [rsp + 32]
    je      .done
    mov     r11d, -1
.dr:
    cmp     r11d, 1
    jg      .drd
    mov     esi, -1
.dc:
    cmp     esi, 1
    jg      .dcd
    mov     eax, [rsp + 16]
    add     eax, r11d
    js      .skip
    cmp     eax, r12d
    jge     .skip
    mov     ecx, [rsp + 20]
    add     ecx, esi
    js      .skip
    cmp     ecx, r13d
    jge     .skip
    mov     edx, eax
    imul    edx, r13d
    add     edx, ecx
    movsxd  rdx, edx
    cmp     dword [r15 + rdx*4], -1
    jne     .skip
    movsxd  rax, eax
    mov     rax, [rbx + rax*8]
    movsxd  rcx, ecx
    cmp     dword [rax + rcx*4], 0
    jne     .skip
    mov     ecx, [rsp + 24]
    mov     [r15 + rdx*4], ecx
    movsxd  rax, r9d
    mov     [r14 + rax*4], edx
    inc     r9d
.skip:
    inc     esi
    jmp     .dc
.dcd:
    inc     r11d
    jmp     .dr
.drd:
    jmp     .bfs
.done:
    movsxd  rcx, ebp
    mov     eax, [r15 + rcx*4]
    jmp     .ret
.bad:
    mov     eax, -1
.ret:
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
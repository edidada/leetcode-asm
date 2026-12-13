; LeetCode 695. Max Area of Island
; int maxAreaOfIsland(int **grid, int gridSize, int *gridColSize)
; 按扁平下标遍历格子，遇到陆地就入栈做四向 flood fill（访问后置 0 当标记）。
;
; System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize, 返回值 eax

default rel

section .text
global maxAreaOfIsland
maxAreaOfIsland:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    lea     r15, [rel stk695]
    mov     ebx, esi
    mov     r12d, [rdx]
    xor     r13d, r13d
    xor     r10d, r10d
.kloop:
    mov     eax, ebx
    imul    eax, r12d
    cmp     r10d, eax
    jge     .done
    mov     eax, r10d
    xor     edx, edx
    div     r12d
    movsxd  rcx, eax
    mov     rsi, [rdi + rcx*8]
    movsxd  rcx, edx
    cmp     dword [rsi + rcx*4], 1
    jne     .knext
    mov     dword [rsi + rcx*4], 0
    mov     [r15], r10d
    mov     r14d, 1
    xor     esi, esi
.bfs:
    test    r14d, r14d
    jz      .bfsd
    dec     r14d
    movsxd  rax, r14d
    mov     eax, [r15 + rax*4]
    inc     esi
    xor     edx, edx
    div     r12d
    mov     r9d, eax
    mov     r11d, edx
    mov     ecx, r9d
    dec     ecx
    js      .u1
    movsxd  rcx, ecx
    mov     rcx, [rdi + rcx*8]
    movsxd  rax, r11d
    cmp     dword [rcx + rax*4], 1
    jne     .u1
    mov     dword [rcx + rax*4], 0
    mov     ecx, r9d
    imul    ecx, r12d
    add     ecx, r11d
    sub     ecx, r12d
    movsxd  rax, r14d
    mov     [r15 + rax*4], ecx
    inc     r14d
.u1:
    mov     ecx, r9d
    inc     ecx
    cmp     ecx, ebx
    jge     .d1
    movsxd  rcx, ecx
    mov     rcx, [rdi + rcx*8]
    movsxd  rax, r11d
    cmp     dword [rcx + rax*4], 1
    jne     .d1
    mov     dword [rcx + rax*4], 0
    mov     ecx, r9d
    imul    ecx, r12d
    add     ecx, r11d
    add     ecx, r12d
    movsxd  rax, r14d
    mov     [r15 + rax*4], ecx
    inc     r14d
.d1:
    mov     ecx, r11d
    dec     ecx
    js      .l1
    movsxd  rax, r9d
    mov     rax, [rdi + rax*8]
    movsxd  rcx, ecx
    cmp     dword [rax + rcx*4], 1
    jne     .l1
    mov     dword [rax + rcx*4], 0
    mov     ecx, r9d
    imul    ecx, r12d
    add     ecx, r11d
    dec     ecx
    movsxd  rax, r14d
    mov     [r15 + rax*4], ecx
    inc     r14d
.l1:
    mov     ecx, r11d
    inc     ecx
    cmp     ecx, r12d
    jge     .r1
    movsxd  rax, r9d
    mov     rax, [rdi + rax*8]
    movsxd  rcx, ecx
    cmp     dword [rax + rcx*4], 1
    jne     .r1
    mov     dword [rax + rcx*4], 0
    mov     ecx, r9d
    imul    ecx, r12d
    add     ecx, r11d
    inc     ecx
    movsxd  rax, r14d
    mov     [r15 + rax*4], ecx
    inc     r14d
.r1:
    jmp     .bfs
.bfsd:
    cmp     esi, r13d
    jle     .knext
    mov     r13d, esi
.knext:
    inc     r10d
    jmp     .kloop
.done:
    mov     eax, r13d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .bss
stk695: resd 8192

section .note.GNU-stack noalloc noexec nowrite progbits
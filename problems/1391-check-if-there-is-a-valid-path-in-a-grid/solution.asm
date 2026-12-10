; LeetCode 1391. Check if There is a Valid Path in a Grid
; bool hasValidPath(int** grid, int gridSize, int* gridColSize)
;
; 6 种街道编码为方向掩码（bit0 上、bit1 右、bit2 下、bit3 左），
; 从 (0,0) 做 DFS：出边方向必须与邻居类型允许的反方向一致。

section .bss
align 16
msk91: resd 8
vis91: resd 100005
stk91: resd 100005

section .data
align 16
drw91: dd -1, 0, 1, 0
dcl91: dd 0, 1, 0, -1

section .text
global hasValidPath
hasValidPath:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 56

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, [rdx]

    lea     rsi, [rel msk91]
    mov     dword [rsi], 0
    mov     dword [rsi + 4], 10
    mov     dword [rsi + 8], 5
    mov     dword [rsi + 12], 12
    mov     dword [rsi + 16], 6
    mov     dword [rsi + 20], 9
    mov     dword [rsi + 24], 3

    lea     rdi, [rel vis91]
    mov     ecx, 100005
    xor     eax, eax
    rep stosd

    mov     eax, r12d
    imul    eax, r13d
    dec     eax
    mov     [rsp], eax

    lea     r8, [rel stk91]
    mov     dword [r8], 0
    mov     r9d, 1
    mov     dword [rel vis91], 1

.dfs:
    test    r9d, r9d
    jz      .no
    dec     r9d
    movsxd  rax, dword [r8 + r9*4]
    cmp     eax, [rsp]
    je      .yes
    xor     edx, edx
    mov     ecx, r13d
    div     ecx
    mov     r14d, eax                 ; r
    mov     r15d, edx                 ; c
    mov     rax, [rbx + r14*8]
    movsxd  rcx, r15d
    movsxd  rdx, dword [rax + rcx*4]
    lea     rdi, [rel msk91]
    mov     r10d, [rdi + rdx*4]
    xor     r11d, r11d
.dir:
    cmp     r11d, 4
    jge     .dfs
    mov     [rsp+16], r11d
    mov     ecx, r11d
    mov     eax, 1
    shl     eax, cl
    test    r10d, eax
    jz      .dn
    movsxd  rax, r11d
    lea     rdi, [rel drw91]
    mov     edx, r14d
    add     edx, [rdi + rax*4]
    js      .dn
    cmp     edx, r12d
    jge     .dn
    lea     rdi, [rel dcl91]
    mov     ecx, r15d
    add     ecx, [rdi + rax*4]
    js      .dn
    cmp     ecx, r13d
    jge     .dn
    ; 目标编号
    mov     eax, edx
    imul    eax, r13d
    add     eax, ecx
    mov     [rsp+8], eax
    ; 邻居掩码
    mov     rdi, [rbx + rdx*8]
    movsxd  rsi, ecx
    movsxd  rsi, dword [rdi + rsi*4]
    lea     rdi, [rel msk91]
    mov     eax, [rdi + rsi*4]
    ; 反方向
    mov     ecx, r11d
    add     ecx, 2
    and     ecx, 3
    mov     edx, 1
    shl     edx, cl
    test    eax, edx
    jz      .dn
    mov     esi, [rsp+8]
    lea     rdi, [rel vis91]
    movsxd  rax, esi
    cmp     dword [rdi + rax*4], 0
    jne     .dn
    mov     dword [rdi + rax*4], 1
    mov     [r8 + r9*4], esi
    inc     r9d
.dn:
    mov     r11d, [rsp+16]
    inc     r11d
    jmp     .dir

.yes:
    mov     eax, 1
    jmp     .ret
.no:
    xor     eax, eax
.ret:
    add     rsp, 56
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

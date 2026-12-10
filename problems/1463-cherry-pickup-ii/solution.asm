; LeetCode 1463. Cherry Pickup II
; int cherryPickup(int** grid, int gridSize, int* gridColSize)
;
; dp[c1][c2] 表示当前行两个机器人分别位于 c1、c2 时的最大收益，逐行滚动。

section .bss
cur63: resd 4905
nxt63: resd 4905

section .text
global cherryPickup
cherryPickup:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 16

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, [rdx]
    lea     r14, [rel cur63]
    lea     r15, [rel nxt63]
    mov     r11d, r13d
    imul    r11d, r13d
    mov     [rsp], r11d              ; 单元数

    mov     eax, 0xFFF0BDC0          ; -1000000
    xor     ecx, ecx
.zi:
    cmp     ecx, r11d
    jge     .zid
    movsxd  rdx, ecx
    mov     [r14 + rdx*4], eax
    inc     ecx
    jmp     .zi
.zid:
    mov     rax, [rbx]
    mov     ecx, [rax]
    mov     edx, r13d
    dec     edx
    movsxd  rdx, edx
    mov     esi, [rax + rdx*4]
    add     ecx, esi
    cmp     r13d, 1
    jne     .k1
    mov     rax, [rbx]
    sub     ecx, [rax]
.k1:
    mov     eax, r13d
    dec     eax
    movsxd  rax, eax
    mov     [r14 + rax*4], ecx

    mov     r10d, 1
.rl:
    cmp     r10d, r12d
    jge     .rld
    mov     r11d, [rsp]
    mov     eax, 0xFFF0BDC0
    xor     ecx, ecx
.zn:
    cmp     ecx, r11d
    jge     .znd
    movsxd  rdx, ecx
    mov     [r15 + rdx*4], eax
    inc     ecx
    jmp     .zn
.znd:
    xor     ecx, ecx                 ; c1
.c1:
    cmp     ecx, r13d
    jge     .c1d
    xor     edx, edx                 ; c2
.c2:
    cmp     edx, r13d
    jge     .c2d
    mov     esi, 0xFFF0BDC0          ; best
    mov     edi, -1
.d1:
    cmp     edi, 1
    jg      .d1d
    mov     ebp, ecx
    add     ebp, edi                 ; nc1
    test    ebp, ebp
    js      .d1n
    cmp     ebp, r13d
    jge     .d1n
    mov     r8d, -1
.d2:
    cmp     r8d, 1
    jg      .d2d
    mov     r9d, edx
    add     r9d, r8d                 ; nc2
    test    r9d, r9d
    js      .d2n
    cmp     r9d, r13d
    jge     .d2n
    mov     eax, ebp
    imul    eax, r13d
    add     eax, r9d
    movsxd  rax, eax
    mov     eax, [r14 + rax*4]
    cmp     eax, esi
    jle     .d2n
    mov     esi, eax
.d2n:
    inc     r8d
    jmp     .d2
.d2d:
    inc     edi
    jmp     .d1
.d1n:
    inc     edi
    jmp     .d1
.d1d:
    cmp     esi, 0xFFF0BDC0
    je      .c2n                     ; 不可达
    movsxd  rax, r10d
    mov     rax, [rbx + rax*8]
    movsxd  rdi, ecx
    mov     r8d, [rax + rdi*4]       ; grid[r][c1]
    cmp     ecx, edx
    je      .g1
    movsxd  rdi, edx
    add     r8d, [rax + rdi*4]       ; grid[r][c2]
.g1:
    add     esi, r8d
    mov     eax, ecx
    imul    eax, r13d
    add     eax, edx
    movsxd  rax, eax
    mov     [r15 + rax*4], esi
.c2n:
    inc     edx
    jmp     .c2
.c2d:
    inc     ecx
    jmp     .c1
.c1d:
    mov     rax, r14
    mov     r14, r15
    mov     r15, rax
    inc     r10d
    jmp     .rl
.rld:
    mov     esi, 0xFFF0BDC0
    mov     ecx, [rsp]
    xor     edx, edx
.fl:
    cmp     edx, ecx
    jge     .fld
    movsxd  rax, edx
    mov     eax, [r14 + rax*4]
    cmp     eax, esi
    jle     .fln
    mov     esi, eax
.fln:
    inc     edx
    jmp     .fl
.fld:
    mov     eax, esi
    add     rsp, 16
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

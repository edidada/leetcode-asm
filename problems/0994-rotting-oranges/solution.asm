; LeetCode 994. Rotting Oranges
; int orangesRotting(int** grid, int gridSize, int* gridColSize)
;
; 多源 BFS：所有腐烂橘子同时入队，按层推进，每层分钟数加一。

section .rodata
drv: db -1, 1, 0, 0
dcv: db 0, 0, -1, 1

section .bss
align 4
qr: resd 10000
qc: resd 10000

section .text
global orangesRotting
orangesRotting:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    mov     rbx, rdi
    mov     r12d, esi
    mov     eax, [rdx]
    mov     r13d, eax
    xor     r14d, r14d
    xor     r15d, r15d
    xor     ebp, ebp
    mov     dword [rsp], 0
    xor     r8d, r8d
.ir:
    cmp     r8d, r12d
    jge     .ird
    movsxd  rax, r8d
    mov     rsi, [rbx + rax*8]
    xor     r9d, r9d
.ic:
    cmp     r9d, r13d
    jge     .icd
    movsxd  rax, r9d
    mov     edx, [rsi + rax*4]
    cmp     edx, 1
    jne     .n1
    inc     ebp
    jmp     .icn
.n1:
    cmp     edx, 2
    jne     .icn
    movsxd  rax, r15d
    lea     rcx, [rel qr]
    mov     [rcx + rax*4], r8d
    lea     rcx, [rel qc]
    mov     [rcx + rax*4], r9d
    inc     r15d
.icn:
    inc     r9d
    jmp     .ic
.icd:
    inc     r8d
    jmp     .ir
.ird:
    test    ebp, ebp
    jnz     .bl
    xor     eax, eax
    jmp     .out
.bl:
    cmp     r14d, r15d
    jge     .bad
    mov     r10d, r15d
.lv:
    cmp     r14d, r10d
    jge     .lvd
    movsxd  rax, r14d
    lea     rcx, [rel qr]
    mov     r8d, [rcx + rax*4]
    lea     rcx, [rel qc]
    mov     r9d, [rcx + rax*4]
    inc     r14d
    mov     dword [rsp + 4], 0
.dr:
    mov     ecx, [rsp + 4]
    cmp     ecx, 4
    jge     .lv
    movsxd  rax, ecx
    lea     rdi, [rel drv]
    movsx   edx, byte [rdi + rax]
    add     edx, r8d
    lea     rdi, [rel dcv]
    movsx   esi, byte [rdi + rax]
    add     esi, r9d
    test    edx, edx
    js      .dn2
    cmp     edx, r12d
    jge     .dn2
    test    esi, esi
    js      .dn2
    cmp     esi, r13d
    jge     .dn2
    movsxd  rax, edx
    mov     rdi, [rbx + rax*8]
    movsxd  rax, esi
    cmp     dword [rdi + rax*4], 1
    jne     .dn2
    mov     dword [rdi + rax*4], 2
    movsxd  rax, r15d
    lea     rdi, [rel qr]
    mov     [rdi + rax*4], edx
    lea     rdi, [rel qc]
    mov     [rdi + rax*4], esi
    inc     r15d
    dec     ebp
.dn2:
    inc     dword [rsp + 4]
    jmp     .dr
.lvd:
    inc     dword [rsp]
    test    ebp, ebp
    jz      .ok
    jmp     .bl
.bad:
    mov     eax, -1
    jmp     .out
.ok:
    mov     eax, [rsp]
.out:
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
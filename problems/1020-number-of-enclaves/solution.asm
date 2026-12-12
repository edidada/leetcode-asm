; LeetCode 1020. Number of Enclaves
; int numEnclaves(int** grid, int gridSize, int* gridColSize)
;
; 从边界上的陆地出发做 BFS，把能走到边界的地全部标成 2，剩下的 1 就是飞地。

section .rodata
drv: db -1, 1, 0, 0
dcv: db 0, 0, -1, 1

section .bss
align 4
qr: resd 260000
qc: resd 260000

section .text
global numEnclaves
numEnclaves:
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
    mov     dword [rsp], 0

    ; 左右两列
    xor     r8d, r8d
.ec:
    cmp     r8d, r12d
    jge     .ecd
    movsxd  rax, r8d
    mov     rsi, [rbx + rax*8]
    xor     r9d, r9d
.ec2:
    cmp     r9d, 2
    jge     .ec2d
    test    r9d, r9d
    jz      .ecp0
    mov     r10d, r13d
    dec     r10d
    jmp     .ecp1
.ecp0:
    xor     r10d, r10d
.ecp1:
    movsxd  rax, r10d
    cmp     dword [rsi + rax*4], 1
    jne     .ecn
    mov     dword [rsi + rax*4], 2
    movsxd  rax, r15d
    lea     rcx, [rel qr]
    mov     [rcx + rax*4], r8d
    lea     rcx, [rel qc]
    mov     [rcx + rax*4], r10d
    inc     r15d
.ecn:
    inc     r9d
    jmp     .ec2
.ec2d:
    inc     r8d
    jmp     .ec
.ecd:
    ; 上下两行
    xor     r8d, r8d
.er:
    cmp     r8d, 2
    jge     .erd
    test    r8d, r8d
    jz      .erp0
    mov     r9d, r12d
    dec     r9d
    jmp     .erp1
.erp0:
    xor     r9d, r9d
.erp1:
    movsxd  rax, r9d
    mov     rsi, [rbx + rax*8]
    xor     r10d, r10d
.er2:
    cmp     r10d, r13d
    jge     .ern
    movsxd  rax, r10d
    cmp     dword [rsi + rax*4], 1
    jne     .er2n
    mov     dword [rsi + rax*4], 2
    movsxd  rax, r15d
    lea     rcx, [rel qr]
    mov     [rcx + rax*4], r9d
    lea     rcx, [rel qc]
    mov     [rcx + rax*4], r10d
    inc     r15d
.er2n:
    inc     r10d
    jmp     .er2
.ern:
    inc     r8d
    jmp     .er
.erd:
.bl:
    cmp     r14d, r15d
    jge     .bld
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
    jge     .bl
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
.dn2:
    inc     dword [rsp + 4]
    jmp     .dr
.bld:
    xor     r8d, r8d
.ct:
    cmp     r8d, r12d
    jge     .ctd
    movsxd  rax, r8d
    mov     rsi, [rbx + rax*8]
    xor     r9d, r9d
.ct2:
    cmp     r9d, r13d
    jge     .ctn
    movsxd  rax, r9d
    cmp     dword [rsi + rax*4], 1
    jne     .ct2n
    inc     dword [rsp]
.ct2n:
    inc     r9d
    jmp     .ct2
.ctn:
    inc     r8d
    jmp     .ct
.ctd:
    mov     eax, [rsp]
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
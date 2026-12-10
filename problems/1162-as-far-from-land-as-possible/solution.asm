; LeetCode 1162. As Far From Land as Possible
; int maxDistance(int** grid, int gridSize, int* gridColSize)
;
; 多源 BFS：所有陆地入队，dist 初始 0，逐层扩散到水域，
; 水域里最大的 dist 就是答案。

section .bss
align 4
afd_dist: resd 10000
afd_q: resd 10000

section .text
global maxDistance
maxDistance:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    mov     rbx, rdi
    mov     r12d, esi
    lea     r13, [rel afd_dist]
    lea     r14, [rel afd_q]

    mov     ecx, 10000
    mov     eax, -1
    lea     rdi, [rel afd_dist]
    rep stosd

    xor     r15d, r15d
    xor     ebp, ebp
.iloop:
    cmp     ebp, r12d
    jge     .id
    xor     r8d, r8d
.jloop:
    cmp     r8d, r12d
    jge     .jd
    movsxd  rax, ebp
    mov     rdx, [rbx + rax*8]
    movsxd  rcx, r8d
    mov     eax, [rdx + rcx*4]
    cmp     eax, 1
    jne     .jn
    mov     eax, ebp
    imul    eax, r12d
    add     eax, r8d
    movsxd  rdx, eax
    mov     dword [r13 + rdx*4], 0
    movsxd  rdx, r15d
    mov     [r14 + rdx*4], eax
    inc     r15d
.jn:
    inc     r8d
    jmp     .jloop
.jd:
    inc     ebp
    jmp     .iloop
.id:
    xor     ebp, ebp
    xor     r9d, r9d
.bfs:
    cmp     ebp, r15d
    jge     .bfsd
    movsxd  rax, ebp
    mov     eax, [r14 + rax*4]
    mov     ecx, eax
    xor     edx, edx
    div     r12d
    mov     r10d, eax
    mov     r11d, edx
    movsxd  rax, ecx
    mov     r8d, [r13 + rax*4]

    ; 上
    test    r10d, r10d
    jz      .d1
    mov     eax, ecx
    sub     eax, r12d
    movsxd  rax, eax
    cmp     dword [r13 + rax*4], -1
    jne     .d1
    lea     edx, [r8d + 1]
    mov     [r13 + rax*4], edx
    movsxd  rax, r15d
    mov     edx, ecx
    sub     edx, r12d
    mov     [r14 + rax*4], edx
    inc     r15d
.d1:
    ; 下
    mov     eax, r10d
    inc     eax
    cmp     eax, r12d
    jge     .d2
    mov     eax, ecx
    add     eax, r12d
    movsxd  rax, eax
    cmp     dword [r13 + rax*4], -1
    jne     .d2
    lea     edx, [r8d + 1]
    mov     [r13 + rax*4], edx
    movsxd  rax, r15d
    mov     edx, ecx
    add     edx, r12d
    mov     [r14 + rax*4], edx
    inc     r15d
.d2:
    ; 左
    test    r11d, r11d
    jz      .d3
    mov     eax, ecx
    dec     eax
    movsxd  rax, eax
    cmp     dword [r13 + rax*4], -1
    jne     .d3
    lea     edx, [r8d + 1]
    mov     [r13 + rax*4], edx
    movsxd  rax, r15d
    mov     edx, ecx
    dec     edx
    mov     [r14 + rax*4], edx
    inc     r15d
.d3:
    ; 右
    mov     eax, r11d
    inc     eax
    cmp     eax, r12d
    jge     .d4
    mov     eax, ecx
    inc     eax
    movsxd  rax, eax
    cmp     dword [r13 + rax*4], -1
    jne     .d4
    lea     edx, [r8d + 1]
    mov     [r13 + rax*4], edx
    movsxd  rax, r15d
    mov     edx, ecx
    inc     edx
    mov     [r14 + rax*4], edx
    inc     r15d
.d4:
    movsxd  rax, ecx
    mov     eax, [r13 + rax*4]
    cmp     eax, r9d
    jle     .pc
    mov     r9d, eax
.pc:
    inc     ebp
    jmp     .bfs
.bfsd:
    cmp     r9d, 0
    jne     .ret
    mov     r9d, -1
.ret:
    mov     eax, r9d
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
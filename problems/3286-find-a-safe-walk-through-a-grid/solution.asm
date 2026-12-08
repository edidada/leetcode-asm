; LeetCode 3286. Find a Safe Walk Through a Grid
; bool findSafeWalk(int **grid, int gridSize, int *gridColSize, int health)
; 0-1 BFS 求从左上到右下所需的最小伤害（进入 1 格扣 1 点），
; 若最小伤害 < health 则可行。
;
; System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize,
;                     ecx = health, 返回值 eax

default rel

section .bss
align 16
sw_dist: resd 10000
sw_deq:  resd 65536
sw_curd: resd 1

section .rodata
sw_dx:   db 1, -1, 0, 0
sw_dy:   db 0, 0, 1, -1

section .text
global findSafeWalk
findSafeWalk:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdi                ; grid
    mov     r12d, esi               ; m
    mov     r13d, dword [rdx]       ; n
    mov     ebp, ecx                ; health

    lea     r14, [rel sw_dist]
    mov     rdi, r14
    mov     eax, 0x3f3f3f3f
    mov     ecx, 10000
    rep stosd

    lea     r15, [rel sw_deq]
    mov     rax, qword [rbx]
    mov     eax, dword [rax]        ; grid[0][0]
    mov     dword [r14], eax
    mov     dword [r15], 0
    xor     r8d, r8d                ; head
    mov     r9d, 1                  ; tail

.bfs:
    cmp     r8d, r9d
    je      .done
    movsxd  r10, dword [r15 + r8*4]
    inc     r8d
    and     r8d, 65535
    mov     r11d, dword [r14 + r10*4]
    mov     dword [rel sw_curd], r11d
    mov     eax, r10d
    xor     edx, edx
    div     r13d
    mov     r10d, eax               ; r
    mov     r11d, edx               ; c
    xor     esi, esi
.mv:
    lea     rax, [rel sw_dy]
    movsx   edi, byte [rax + rsi]
    add     edi, r10d
    cmp     edi, 0
    jl      .mv_next
    cmp     edi, r12d
    jge     .mv_next
    lea     rax, [rel sw_dx]
    movsx   edx, byte [rax + rsi]
    add     edx, r11d
    cmp     edx, 0
    jl      .mv_next
    cmp     edx, r13d
    jge     .mv_next
    mov     eax, edi
    imul    eax, r13d
    add     eax, edx                ; nidx
    mov     rcx, qword [rbx + rdi*8]
    mov     ecx, dword [rcx + rdx*4] ; 进入代价
    mov     edi, ecx
    add     ecx, dword [rel sw_curd]
    cmp     ecx, dword [r14 + rax*4]
    jge     .mv_next
    mov     dword [r14 + rax*4], ecx
    test    edi, edi
    jnz     .push_back
    dec     r8d
    and     r8d, 65535
    mov     dword [r15 + r8*4], eax
    jmp     .mv_next
.push_back:
    mov     dword [r15 + r9*4], eax
    inc     r9d
    and     r9d, 65535
.mv_next:
    inc     esi
    cmp     esi, 4
    jl      .mv
    jmp     .bfs

.done:
    mov     eax, r12d
    dec     eax
    imul    eax, r13d
    add     eax, r13d
    dec     eax
    movsxd  rax, eax
    mov     eax, dword [r14 + rax*4]
    cmp     eax, ebp
    setl    al
    movzx   eax, al
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

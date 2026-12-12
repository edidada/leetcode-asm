; LeetCode 1219. Path with Maximum Gold
; int getMaximumGold(int** grid, int gridSize, int* gridColSize)
;
; 网格最大值 25，直接 DFS 回溯：进入格子把金子清零当访问标记，回溯时还原。

section .bss
align 8
gmg_g:  resq 1
gmg_cs: resq 1
gmg_n:  resd 1

section .text

; edi = r, esi = c -> eax = 从该格出发能拿到的最大金子
gmg_dfs:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     ebx, edi
    mov     ebp, esi
    test    ebx, ebx
    js      .zero
    cmp     ebx, [rel gmg_n]
    jge     .zero
    mov     r12, [rel gmg_g]
    mov     rax, [rel gmg_cs]
    movsxd  rcx, ebx
    mov     r13d, [rax + rcx*4]
    test    ebp, ebp
    js      .zero
    cmp     ebp, r13d
    jge     .zero
    mov     r14, [r12 + rcx*8]
    movsxd  rdx, ebp
    mov     r15d, [r14 + rdx*4]
    test    r15d, r15d
    jz      .zero
    mov     dword [r14 + rdx*4], 0

    xor     r12d, r12d                ; best
    ; 上
    lea     edi, [rbx - 1]
    mov     esi, ebp
    call    gmg_dfs
    cmp     eax, r12d
    jle     .d2
    mov     r12d, eax
.d2:
    ; 下
    lea     edi, [rbx + 1]
    mov     esi, ebp
    call    gmg_dfs
    cmp     eax, r12d
    jle     .d3
    mov     r12d, eax
.d3:
    ; 左
    mov     edi, ebx
    lea     esi, [rbp - 1]
    call    gmg_dfs
    cmp     eax, r12d
    jle     .d4
    mov     r12d, eax
.d4:
    ; 右
    mov     edi, ebx
    lea     esi, [rbp + 1]
    call    gmg_dfs
    cmp     eax, r12d
    jle     .d5
    mov     r12d, eax
.d5:
    ; 还原
    mov     rax, [rel gmg_g]
    movsxd  rcx, ebx
    mov     r14, [rax + rcx*8]
    movsxd  rdx, ebp
    mov     [r14 + rdx*4], r15d
    lea     eax, [r12d + r15d]
    jmp     .ret
.zero:
    xor     eax, eax
.ret:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

global getMaximumGold
getMaximumGold:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     [rel gmg_g], rdi
    mov     [rel gmg_cs], rdx         ; gridColSize
    mov     [rel gmg_n], esi          ; gridSize
    mov     r12d, esi                 ; rows
    xor     r13d, r13d                ; best
    xor     ebx, ebx
.r:
    cmp     ebx, r12d
    jge     .rd
    xor     ebp, ebp
.c:
    mov     rax, [rel gmg_cs]
    movsxd  rcx, ebx
    cmp     ebp, [rax + rcx*4]
    jge     .cd
    mov     edi, ebx
    mov     esi, ebp
    call    gmg_dfs
    cmp     eax, r13d
    jle     .cn
    mov     r13d, eax
.cn:
    inc     ebp
    jmp     .c
.cd:
    inc     ebx
    jmp     .r
.rd:
    mov     eax, r13d
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
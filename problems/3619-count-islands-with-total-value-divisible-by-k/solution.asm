; LeetCode 3619. Count Islands with Total Value Divisible by K
; int countIslands(int **grid, int gridSize, int *gridColSize, int k)
; 四连通岛屿：DFS 求每个岛屿的权值和，统计 sum % k == 0 的岛屿数量。
; 用显式栈避免递归，并额外使用 visited 数组（不修改输入网格）。
;
; System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize, ecx = k

default rel

section .bss
align 8
visited: resb 1000005
stack:   resd 1000005

section .text
global countIslands
countIslands:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 16

    mov     r12d, esi               ; 行数
    mov     r13d, [rdx]             ; 列数
    mov     r14, rdi                ; grid
    mov     r15d, ecx               ; k
    lea     rbx, [rel visited]
    lea     rbp, [rel stack]

    mov     eax, r12d
    imul    eax, r13d
    mov     [rsp], eax              ; total
    mov     dword [rsp + 4], 0      ; 答案

    mov     rdi, rbx
    xor     eax, eax
    mov     ecx, [rsp]
    rep stosb

    xor     r9d, r9d                ; 当前扫描下标
.cell_loop:
    cmp     r9d, [rsp]
    jge     .done
    cmp     byte [rbx + r9], 0
    jne     .cell_next

    ; 取 (i, j)
    mov     eax, r9d
    xor     edx, edx
    div     r13d
    mov     ecx, eax                ; i
    mov     edi, edx                ; j

    mov     rax, [r14 + rcx*8]
    cmp     dword [rax + rdi*4], 0
    jle     .cell_next

    ; 开始一个岛屿
    mov     byte [rbx + r9], 1
    mov     [rbp], r9d
    mov     r10d, 1                 ; 栈顶
    xor     r11, r11                ; 权值和

.dfs:
    test    r10d, r10d
    jz      .island_done
    dec     r10d
    mov     esi, [rbp + r10*4]      ; cur

    mov     eax, esi
    xor     edx, edx
    div     r13d
    mov     ecx, eax                ; i
    mov     edi, edx                ; j

    mov     rax, [r14 + rcx*8]
    movsxd  rax, dword [rax + rdi*4]
    add     r11, rax

    ; 上
    test    ecx, ecx
    jz      .no_up
    lea     r8d, [rcx - 1]
    imul    r8d, r13d
    add     r8d, edi
    cmp     byte [rbx + r8], 0
    jne     .no_up
    mov     rax, [r14 + rcx*8 - 8]
    cmp     dword [rax + rdi*4], 0
    jle     .no_up
    mov     byte [rbx + r8], 1
    mov     [rbp + r10*4], r8d
    inc     r10d
.no_up:

    ; 下
    lea     r8d, [rcx + 1]
    cmp     r8d, r12d
    jge     .no_down
    imul    r8d, r13d
    add     r8d, edi
    cmp     byte [rbx + r8], 0
    jne     .no_down
    mov     rax, [r14 + rcx*8 + 8]
    cmp     dword [rax + rdi*4], 0
    jle     .no_down
    mov     byte [rbx + r8], 1
    mov     [rbp + r10*4], r8d
    inc     r10d
.no_down:

    ; 左
    test    edi, edi
    jz      .no_left
    lea     r8d, [rdi - 1]
    mov     eax, ecx
    imul    eax, r13d
    add     eax, r8d
    cmp     byte [rbx + rax], 0
    jne     .no_left
    mov     rdx, [r14 + rcx*8]
    cmp     dword [rdx + rdi*4 - 4], 0
    jle     .no_left
    mov     byte [rbx + rax], 1
    mov     [rbp + r10*4], eax
    inc     r10d
.no_left:

    ; 右
    lea     r8d, [rdi + 1]
    cmp     r8d, r13d
    jge     .no_right
    mov     eax, ecx
    imul    eax, r13d
    add     eax, r8d
    cmp     byte [rbx + rax], 0
    jne     .no_right
    mov     rdx, [r14 + rcx*8]
    cmp     dword [rdx + rdi*4 + 4], 0
    jle     .no_right
    mov     byte [rbx + rax], 1
    mov     [rbp + r10*4], eax
    inc     r10d
.no_right:
    jmp     .dfs

.island_done:
    mov     rax, r11
    xor     edx, edx
    mov     ecx, r15d
    div     rcx
    test    rdx, rdx
    jnz     .cell_next
    inc     dword [rsp + 4]

.cell_next:
    inc     r9d
    jmp     .cell_loop

.done:
    mov     eax, [rsp + 4]
    add     rsp, 16
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

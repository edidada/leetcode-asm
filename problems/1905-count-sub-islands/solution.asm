; LeetCode 1905. Count Sub Islands
; int countSubIslands(int **grid1, int grid1Size, int *grid1ColSize,
;                     int **grid2, int grid2Size, int *grid2ColSize)
; 遍历 grid2，对每个未访问的岛屿做显式栈 DFS。若岛屿中所有格子
; 在 grid1 中也是陆地，则该岛是子岛。visited 与栈使用静态数组。
;
; System V AMD64 ABI: rdi = grid1, esi = grid1Size, rdx = grid1ColSize,
;                     rcx = grid2, r8 = grid2Size, r9 = grid2ColSize

default rel

section .bss
gi_visited:
    resb 1000000
align 4
gi_stack:
    resd 1000000
gi_ok:
    resd 1
gi_count:
    resd 1

section .text
global countSubIslands
countSubIslands:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi                ; grid1
    mov     r12, rcx                ; grid2
    mov     r15d, r8d               ; 行数
    mov     ebp, dword [r9]         ; 列数

    lea     r13, [rel gi_visited]
    lea     r14, [rel gi_stack]

    ; 清空访问标记
    mov     rcx, r15
    imul    rcx, rbp
    mov     rdi, r13
    xor     eax, eax
    rep     stosb

    mov     dword [rel gi_count], 0
    xor     r10d, r10d              ; row
.row_loop:
    cmp     r10d, r15d
    jge     .done
    xor     r11d, r11d              ; col
.col_loop:
    cmp     r11d, ebp
    jge     .next_row

    mov     rax, qword [r12 + r10*8]
    cmp     dword [rax + r11*4], 1
    jne     .next_col

    mov     eax, r10d
    imul    eax, ebp
    add     eax, r11d               ; 线性下标
    cmp     byte [r13 + rax], 0
    jne     .next_col

    ; 开始一个新的岛屿
    mov     dword [rel gi_ok], 1
    xor     r8d, r8d                ; 栈大小
    mov     dword [r14], eax
    inc     r8d
    mov     byte [r13 + rax], 1

.bfs:
    test    r8d, r8d
    jz      .bfs_done
    dec     r8d
    mov     r9d, dword [r14 + r8*4]

    mov     eax, r9d
    xor     edx, edx
    div     ebp
    mov     ecx, eax                ; row
    ; edx = col

    mov     rax, qword [rbx + rcx*8]
    cmp     dword [rax + rdx*4], 1
    je      .g1_ok
    mov     dword [rel gi_ok], 0
.g1_ok:

    ; 上
    test    ecx, ecx
    jz      .down
    mov     esi, r9d
    sub     esi, ebp
    cmp     byte [r13 + rsi], 0
    jne     .down
    mov     rax, qword [r12 + rcx*8 - 8]
    cmp     dword [rax + rdx*4], 1
    jne     .down
    mov     byte [r13 + rsi], 1
    mov     dword [r14 + r8*4], esi
    inc     r8d
.down:
    lea     eax, [rcx + 1]
    cmp     eax, r15d
    jge     .left
    lea     esi, [r9 + rbp]
    cmp     byte [r13 + rsi], 0
    jne     .left
    mov     rax, qword [r12 + rcx*8 + 8]
    cmp     dword [rax + rdx*4], 1
    jne     .left
    mov     byte [r13 + rsi], 1
    mov     dword [r14 + r8*4], esi
    inc     r8d
.left:
    test    edx, edx
    jz      .right
    lea     esi, [r9 - 1]
    cmp     byte [r13 + rsi], 0
    jne     .right
    mov     rax, qword [r12 + rcx*8]
    lea     edi, [rdx - 1]
    cmp     dword [rax + rdi*4], 1
    jne     .right
    mov     byte [r13 + rsi], 1
    mov     dword [r14 + r8*4], esi
    inc     r8d
.right:
    lea     eax, [rdx + 1]
    cmp     eax, ebp
    jge     .bfs
    lea     esi, [r9 + 1]
    cmp     byte [r13 + rsi], 0
    jne     .bfs
    mov     rax, qword [r12 + rcx*8]
    cmp     dword [rax + rdx*4 + 4], 1
    jne     .bfs
    mov     byte [r13 + rsi], 1
    mov     dword [r14 + r8*4], esi
    inc     r8d
    jmp     .bfs

.bfs_done:
    cmp     dword [rel gi_ok], 0
    je      .next_col
    inc     dword [rel gi_count]

.next_col:
    inc     r11d
    jmp     .col_loop
.next_row:
    inc     r10d
    jmp     .row_loop

.done:
    mov     eax, dword [rel gi_count]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

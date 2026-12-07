; LeetCode 2658. Maximum Number of Fish in a Grid
; int findMaxFish(int **grid, int gridSize, int *gridColSize)
; 显式栈 DFS 洪水填充；每块连通水域的鱼数求和，取最大值。
; 位置编码为 r * 1024 + c，避免除法。
;
; System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize

default rel

section .bss
align 4
mf_stack: resd 4096

section .text
global findMaxFish
findMaxFish:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; grid
    mov     r13d, esi               ; rows
    mov     r14, rdx                ; gridColSize
    xor     r15d, r15d              ; best
    lea     rbx, [rel mf_stack]

    xor     r8d, r8d                ; i
.row:
    cmp     r8d, r13d
    jge     .done
    mov     r11d, dword [r14 + r8*4] ; cols
    xor     r9d, r9d                ; j
.col:
    cmp     r9d, r11d
    jge     .next_row
    mov     rax, qword [r12 + r8*8]
    cmp     dword [rax + r9*4], 0
    je      .next_col

    ; 以 (i, j) 为起点做 DFS
    mov     eax, r8d
    shl     eax, 10
    add     eax, r9d
    mov     dword [rbx], eax
    mov     ebp, 1                  ; 栈顶
    xor     r10d, r10d              ; 鱼数

.flood:
    test    ebp, ebp
    jz      .flood_done
    dec     ebp
    mov     eax, dword [rbx + rbp*4]
    mov     ecx, eax
    shr     ecx, 10                 ; r
    mov     edx, eax
    and     edx, 1023               ; c

    mov     rdi, qword [r12 + rcx*8]
    mov     esi, dword [rdi + rdx*4]
    test    esi, esi
    jz      .flood
    mov     dword [rdi + rdx*4], 0
    add     r10d, esi

    ; 上
    test    ecx, ecx
    jz      .no_up
    lea     eax, [rcx - 1]
    mov     rdi, qword [r12 + rax*8]
    cmp     dword [rdi + rdx*4], 0
    je      .no_up
    shl     eax, 10
    add     eax, edx
    mov     dword [rbx + rbp*4], eax
    inc     ebp
.no_up:
    ; 下
    lea     eax, [rcx + 1]
    cmp     eax, r13d
    jge     .no_down
    mov     rdi, qword [r12 + rax*8]
    cmp     dword [rdi + rdx*4], 0
    je      .no_down
    shl     eax, 10
    add     eax, edx
    mov     dword [rbx + rbp*4], eax
    inc     ebp
.no_down:
    ; 左
    test    edx, edx
    jz      .no_left
    lea     eax, [rdx - 1]
    mov     rdi, qword [r12 + rcx*8]
    cmp     dword [rdi + rax*4], 0
    je      .no_left
    mov     edi, ecx
    shl     edi, 10
    add     edi, eax
    mov     dword [rbx + rbp*4], edi
    inc     ebp
.no_left:
    ; 右
    mov     eax, edx
    inc     eax
    mov     edi, dword [r14 + rcx*4]
    cmp     eax, edi
    jge     .no_right
    mov     rdi, qword [r12 + rcx*8]
    cmp     dword [rdi + rax*4], 0
    je      .no_right
    mov     edi, ecx
    shl     edi, 10
    add     edi, eax
    mov     dword [rbx + rbp*4], edi
    inc     ebp
.no_right:
    jmp     .flood

.flood_done:
    cmp     r10d, r15d
    jle     .next_col
    mov     r15d, r10d

.next_col:
    inc     r9d
    jmp     .col

.next_row:
    inc     r8d
    jmp     .row

.done:
    mov     eax, r15d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

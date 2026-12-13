; LeetCode 463. Island Perimeter
; int islandPerimeter(int **grid, int gridSize, int *gridColSize)
;
; 每个陆地格子贡献 4 条边，与上/左陆地相邻各扣 2 条。

default rel

section .text

global islandPerimeter
islandPerimeter:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    mov     r13d, esi
    mov     r14d, [rdx]

    xor     r15d, r15d
    xor     ebx, ebx
.row:
    cmp     ebx, r13d
    jge     .done
    xor     ebp, ebp
.col:
    cmp     ebp, r14d
    jge     .row_done
    mov     rax, [r12 + rbx*8]
    cmp     dword [rax + rbp*4], 1
    jne     .next
    add     r15d, 4
    test    ebx, ebx
    jz      .left
    mov     rdx, [r12 + rbx*8 - 8]
    cmp     dword [rdx + rbp*4], 1
    jne     .left
    sub     r15d, 2
.left:
    test    ebp, ebp
    jz      .next
    mov     rdx, [r12 + rbx*8]
    cmp     dword [rdx + rbp*4 - 4], 1
    jne     .next
    sub     r15d, 2
.next:
    inc     ebp
    jmp     .col
.row_done:
    inc     ebx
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
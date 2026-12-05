; LeetCode 463. Island Perimeter
; int islandPerimeter(int **grid, int gridSize, int *gridColSize)
; 每个陆地格子先算 4 条边，再减去与上方、左方相邻陆地的重复边。
;
; System V AMD64 ABI: rdi = grid, esi = rows, rdx = gridColSize, 返回值 eax

default rel

section .text
global islandPerimeter
islandPerimeter:
    xor     eax, eax                ; perimeter
    xor     ecx, ecx                ; row

.outer:
    cmp     ecx, esi
    jge     .done
    mov     r8, qword [rdi + rcx*8]     ; current row
    mov     r9d, dword [rdx + rcx*4]    ; columns
    xor     r10d, r10d                  ; column

.inner:
    cmp     r10d, r9d
    jge     .next_row
    cmp     dword [r8 + r10*4], 0
    je      .next_cell

    add     eax, 4

    test    ecx, ecx
    jz      .check_left
    mov     r11, qword [rdi + rcx*8 - 8]
    cmp     dword [r11 + r10*4], 0
    je      .check_left
    sub     eax, 2

.check_left:
    test    r10d, r10d
    jz      .next_cell
    cmp     dword [r8 + r10*4 - 4], 0
    je      .next_cell
    sub     eax, 2

.next_cell:
    inc     r10d
    jmp     .inner

.next_row:
    inc     ecx
    jmp     .outer

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

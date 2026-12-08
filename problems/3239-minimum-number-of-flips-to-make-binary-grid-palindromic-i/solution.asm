; LeetCode 3239. Minimum Number of Flips to Make Binary Grid Palindromic I
; int minFlips(int **grid, int gridSize, int *gridColSize)
; 目标要么让每一行回文，要么让每一列回文，取两种方案的较小值。
; 每一对不相同的格子需要一次翻转。
;
; System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize

default rel

section .text
global minFlips
minFlips:
    push    rbx
    mov     r8d, dword [rdx]        ; n = columns
    mov     r9d, esi                ; m = rows

    ; 行方向
    xor     r10d, r10d              ; row flips
    xor     ecx, ecx                ; i
.row_loop:
    cmp     ecx, r9d
    jge     .row_done
    mov     rax, [rdi + rcx*8]
    mov     edx, r8d
    dec     edx                     ; right = n - 1
    xor     r11d, r11d              ; j
.row_j:
    cmp     r11d, edx
    jge     .row_next
    mov     esi, dword [rax + r11*4]
    cmp     esi, dword [rax + rdx*4]
    je      .row_eq
    inc     r10d
.row_eq:
    inc     r11d
    dec     edx
    jmp     .row_j
.row_next:
    inc     ecx
    jmp     .row_loop
.row_done:

    ; 列方向
    xor     r11d, r11d              ; col flips
    xor     edx, edx                ; j
.col_loop:
    cmp     edx, r8d
    jge     .col_done
    xor     ecx, ecx                ; i
    mov     eax, r9d
    dec     eax                     ; bottom = m - 1 - i
.col_i:
    cmp     ecx, eax
    jge     .col_next
    mov     rsi, [rdi + rcx*8]
    mov     rbx, [rdi + rax*8]
    mov     esi, dword [rsi + rdx*4]
    cmp     esi, dword [rbx + rdx*4]
    je      .col_eq
    inc     r11d
.col_eq:
    inc     ecx
    dec     eax
    jmp     .col_i
.col_next:
    inc     edx
    jmp     .col_loop
.col_done:

    mov     eax, r10d
    cmp     eax, r11d
    jle     .ret
    mov     eax, r11d
.ret:
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

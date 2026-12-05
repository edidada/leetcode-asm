; LeetCode 1572. Matrix Diagonal Sum
; int diagonalSum(int **mat, int matSize, int *matColSize)
; 累加主对角线与副对角线，奇数阶时减去被重复计算的中心元素。
;
; System V AMD64 ABI: rdi = mat, esi = matSize, rdx = matColSize

default rel

section .text
global diagonalSum
diagonalSum:
    xor     eax, eax                ; sum = 0
    xor     ecx, ecx                ; i = 0
    lea     r11d, [rsi - 1]         ; last column index

.loop:
    cmp     ecx, esi
    jge     .center
    mov     r8, qword [rdi + rcx*8] ; row pointer
    add     eax, dword [r8 + rcx*4] ; mat[i][i]
    mov     r9d, r11d
    sub     r9d, ecx                ; n - 1 - i
    add     eax, dword [r8 + r9*4]  ; mat[i][n - 1 - i]
    inc     ecx
    jmp     .loop

.center:
    test    esi, 1
    jz      .done
    mov     ecx, esi
    shr     ecx, 1
    mov     r8, qword [rdi + rcx*8]
    sub     eax, dword [r8 + rcx*4] ; subtract mat[n/2][n/2]

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

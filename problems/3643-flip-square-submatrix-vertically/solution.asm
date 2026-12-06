; LeetCode 3643. Flip Square Submatrix Vertically
; int **flipSubmatrixVertically(int **grid, int gridSize, int *gridColSize, int x, int y, int k)
; 在以 (x, y) 为左上角、边长 k 的子矩阵内，把第 t 行与第 k-1-t 行的对应区间元素互换。
;
; System V AMD64 ABI

default rel

section .text
global flipSubmatrixVertically
flipSubmatrixVertically:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    mov     rbx, rdi
    mov     ebp, r9d
    shr     ebp, 1
    xor     r12d, r12d
.rowloop:
    cmp     r12d, ebp
    jge     .done
    mov     eax, ecx
    add     eax, r12d
    mov     r13, [rbx + rax * 8]
    mov     eax, ecx
    add     eax, r9d
    dec     eax
    sub     eax, r12d
    mov     r14, [rbx + rax * 8]
    xor     r11d, r11d
.colloop:
    cmp     r11d, r9d
    jge     .next_row
    mov     eax, r8d
    add     eax, r11d
    mov     edi, dword [r14 + rax * 4]
    mov     edx, dword [r13 + rax * 4]
    mov     dword [r13 + rax * 4], edi
    mov     dword [r14 + rax * 4], edx
    inc     r11d
    jmp     .colloop
.next_row:
    inc     r12d
    jmp     .rowloop
.done:
    mov     rax, rbx
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

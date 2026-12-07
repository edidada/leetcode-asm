; LeetCode 64. Minimum Path Sum
; int minPathSum(int **grid, int m, int n)
; 一维滚动 DP。
;
; System V AMD64 ABI: rdi = grid, esi = m, edx = n

default rel

section .bss
align 4
mp_dp:
    resd 200

section .text
global minPathSum
minPathSum:
    lea     r8, [rel mp_dp]
    mov     rax, qword [rdi]
    xor     ecx, ecx
    xor     r9d, r9d
.row0:
    cmp     ecx, edx
    jge     .rows
    add     r9d, dword [rax + rcx * 4]
    mov     dword [r8 + rcx * 4], r9d
    inc     ecx
    jmp     .row0
.rows:
    mov     ecx, 1
.row:
    cmp     ecx, esi
    jge     .done
    mov     r11, qword [rdi + rcx * 8]
    mov     eax, dword [r11]
    add     dword [r8], eax
    mov     r9d, 1
.col:
    cmp     r9d, edx
    jge     .next_row
    mov     eax, dword [r8 + r9 * 4]
    mov     r10d, r9d
    dec     r10d
    mov     r10d, dword [r8 + r10 * 4]
    cmp     r10d, eax
    jge     .pick
    mov     eax, r10d
.pick:
    mov     r10d, dword [r11 + r9 * 4]
    add     eax, r10d
    mov     dword [r8 + r9 * 4], eax
    inc     r9d
    jmp     .col
.next_row:
    inc     ecx
    jmp     .row
.done:
    mov     eax, edx
    dec     eax
    mov     eax, dword [r8 + rax * 4]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

; LeetCode 63. Unique Paths II
; int uniquePathsWithObstacles(int **grid, int m, int n)
; 一维滚动 DP，障碍格置 0。
;
; System V AMD64 ABI: rdi = grid, esi = m, edx = n

default rel

section .bss
align 4
uo_dp:
    resd 200

section .text
global uniquePathsWithObstacles
uniquePathsWithObstacles:
    lea     r8, [rel uo_dp]
    mov     rax, qword [rdi]
    xor     r9d, r9d
    cmpl    $0, dword [rax]
    jne     .first_zero
    mov     r9d, 1
.first_zero:
    mov     dword [r8], r9d
    mov     r10d, 1
.row0:
    cmp     r10d, edx
    jge     .rows
    xor     r9d, r9d
    cmpl    $0, dword [rax + r10 * 4]
    jne     .row0_store
    mov     r9d, dword [r8 + r10 * 4 - 4]
.row0_store:
    mov     dword [r8 + r10 * 4], r9d
    inc     r10d
    jmp     .row0
.rows:
    mov     ecx, 1
.row:
    cmp     ecx, esi
    jge     .done
    mov     r11, qword [rdi + rcx * 8]
    cmpl    $0, dword [r11]
    je      .j_setup
    mov     dword [r8], 0
.j_setup:
    mov     r9d, 1
.col:
    cmp     r9d, edx
    jge     .next_row
    cmpl    $0, dword [r11 + r9 * 4]
    je      .free
    mov     dword [r8 + r9 * 4], 0
    jmp     .col_next
.free:
    mov     r10d, dword [r8 + r9 * 4]
    mov     eax, r9d
    dec     eax
    add     r10d, dword [r8 + rax * 4]
    mov     dword [r8 + r9 * 4], r10d
.col_next:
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

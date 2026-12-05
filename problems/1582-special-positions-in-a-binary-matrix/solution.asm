; LeetCode 1582. Special Positions in a Binary Matrix
; int numSpecial(int **mat, int matSize, int *matColSize)
; 先统计每行、每列的和，再找出满足 rowSum == 1、colSum == 1 且值为 1 的位置。
;
; System V AMD64 ABI: rdi = mat, esi = matSize, rdx = matColSize

default rel

section .bss
align 4
special_row_sums:
    resd 100
special_col_sums:
    resd 100

section .text
global numSpecial
numSpecial:
    push    rbx
    lea     r8, [rel special_row_sums]
    lea     r9, [rel special_col_sums]

    ; 清零行和、列和数组
    xor     ecx, ecx
    xor     eax, eax
.zero:
    cmp     ecx, 100
    jge     .rows
    mov     dword [r8 + rcx*4], 0
    mov     dword [r9 + rcx*4], 0
    inc     ecx
    jmp     .zero

.rows:
    xor     ecx, ecx                ; row index
.row_loop:
    cmp     ecx, esi
    jge     .count_setup
    mov     r10, qword [rdi + rcx*8]
    mov     r11d, dword [rdx + rcx*4]
    xor     eax, eax                ; column index
.col_loop:
    cmp     eax, r11d
    jge     .row_next
    mov     ebx, dword [r10 + rax*4]
    add     dword [r8 + rcx*4], ebx
    add     dword [r9 + rax*4], ebx
    inc     eax
    jmp     .col_loop
.row_next:
    inc     ecx
    jmp     .row_loop

.count_setup:
    xor     eax, eax                ; answer
    xor     ecx, ecx                ; row index
.count_loop:
    cmp     ecx, esi
    jge     .done
    cmp     dword [r8 + rcx*4], 1
    jne     .count_next
    mov     r10, qword [rdi + rcx*8]
    mov     r11d, dword [rdx + rcx*4]
    xor     ebx, ebx                ; column index
.count_inner:
    cmp     ebx, r11d
    jge     .count_next
    cmp     dword [r9 + rbx*4], 1
    jne     .inner_next
    cmp     dword [r10 + rbx*4], 1
    jne     .inner_next
    inc     eax
.inner_next:
    inc     ebx
    jmp     .count_inner
.count_next:
    inc     ecx
    jmp     .count_loop

.done:
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

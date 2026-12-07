; LeetCode 73. Set Matrix Zeroes
; void setZeroes(int **matrix, int m, int n)
; 首行首列做标记 + 两个布尔标志。
;
; System V AMD64 ABI: rdi = matrix, esi = m, edx = n

default rel

section .text
global setZeroes
setZeroes:
    xor     r8d, r8d
    xor     r9d, r9d
    mov     rax, qword [rdi]
    xor     ecx, ecx
.row0:
    cmp     ecx, edx
    jge     .col0_setup
    cmpl    $0, dword [rax + rcx * 4]
    jne     .row0_next
    mov     r8d, 1
.row0_next:
    inc     ecx
    jmp     .row0
.col0_setup:
    xor     ecx, ecx
.col0:
    cmp     ecx, esi
    jge     .mark
    mov     r10, qword [rdi + rcx * 8]
    cmpl    $0, dword [r10]
    jne     .col0_next
    mov     r9d, 1
.col0_next:
    inc     ecx
    jmp     .col0
.mark:
    mov     ecx, 1
.mark_i:
    cmp     ecx, esi
    jge     .apply_rows
    mov     r10, qword [rdi + rcx * 8]
    mov     r11d, 1
.mark_j:
    cmp     r11d, edx
    jge     .mark_i_next
    cmpl    $0, dword [r10 + r11 * 4]
    jne     .mark_j_next
    mov     rax, qword [rdi]
    mov     dword [rax + r11 * 4], 0
    mov     dword [r10], 0
.mark_j_next:
    inc     r11d
    jmp     .mark_j
.mark_i_next:
    inc     ecx
    jmp     .mark_i
.apply_rows:
    mov     ecx, 1
.ai:
    cmp     ecx, esi
    jge     .apply_cols
    mov     r10, qword [rdi + rcx * 8]
    cmpl    $0, dword [r10]
    jne     .ai_next
    xor     r11d, r11d
.zrow:
    cmp     r11d, edx
    jge     .ai_next
    mov     dword [r10 + r11 * 4], 0
    inc     r11d
    jmp     .zrow
.ai_next:
    inc     ecx
    jmp     .ai
.apply_cols:
    mov     ecx, 1
.ci:
    cmp     ecx, edx
    jge     .apply_first
    mov     rax, qword [rdi]
    cmpl    $0, dword [rax + rcx * 4]
    jne     .ci_next
    xor     r11d, r11d
.zcol:
    cmp     r11d, esi
    jge     .ci_next
    mov     r10, qword [rdi + r11 * 8]
    mov     dword [r10 + rcx * 4], 0
    inc     r11d
    jmp     .zcol
.ci_next:
    inc     ecx
    jmp     .ci
.apply_first:
    test    r8d, r8d
    jz      .first_col
    mov     rax, qword [rdi]
    xor     ecx, ecx
.zr0:
    cmp     ecx, edx
    jge     .first_col
    mov     dword [rax + rcx * 4], 0
    inc     ecx
    jmp     .zr0
.first_col:
    test    r9d, r9d
    jz      .done
    xor     ecx, ecx
.zc0:
    cmp     ecx, esi
    jge     .done
    mov     r10, qword [rdi + rcx * 8]
    mov     dword [r10], 0
    inc     ecx
    jmp     .zc0
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

; LeetCode 62. Unique Paths
; int uniquePaths(int m, int n)
; 一维滚动 DP。
;
; System V AMD64 ABI: edi = m, esi = n

default rel

section .bss
align 4
up_dp:
    resd 200

section .text
global uniquePaths
uniquePaths:
    lea     r8, [rel up_dp]
    mov     r11d, esi
    xor     ecx, ecx
.init:
    cmp     ecx, r11d
    jge     .rows
    mov     dword [r8 + rcx * 4], 1
    inc     ecx
    jmp     .init
.rows:
    mov     ecx, 1
.row:
    cmp     ecx, edi
    jge     .done
    mov     r9d, 1
.col:
    cmp     r9d, r11d
    jge     .next_row
    mov     eax, dword [r8 + r9 * 4]
    mov     r10d, r9d
    dec     r10d
    add     eax, dword [r8 + r10 * 4]
    mov     dword [r8 + r9 * 4], eax
    inc     r9d
    jmp     .col
.next_row:
    inc     ecx
    jmp     .row
.done:
    mov     eax, r11d
    dec     eax
    mov     eax, dword [r8 + rax * 4]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

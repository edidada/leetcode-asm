; LeetCode 120. Triangle
; int minimumTotal(int **triangle, int rows)
; 自底向上一维滚动 DP。
;
; System V AMD64 ABI: rdi = triangle, esi = rows

default rel

section .bss
align 4
tri_dp:
    resd 512

section .text
global minimumTotal
minimumTotal:
    lea     r8, [rel tri_dp]
    mov     eax, esi
    dec     eax
    mov     edx, eax
    mov     rax, qword [rdi + rdx * 8]
    xor     ecx, ecx
.copy:
    cmp     ecx, esi
    jge     .rows
    mov     r9d, dword [rax + rcx * 4]
    mov     dword [r8 + rcx * 4], r9d
    inc     ecx
    jmp     .copy
.rows:
    mov     ecx, esi
    sub     ecx, 2
.i:
    cmp     ecx, 0
    jl      .done
    mov     r11, qword [rdi + rcx * 8]
    xor     edx, edx
.j:
    cmp     edx, ecx
    jg      .next_i
    mov     eax, dword [r8 + rdx * 4]
    mov     r9d, edx
    inc     r9d
    mov     r9d, dword [r8 + r9 * 4]
    cmp     r9d, eax
    jge     .pick
    mov     eax, r9d
.pick:
    mov     r10d, dword [r11 + rdx * 4]
    add     eax, r10d
    mov     dword [r8 + rdx * 4], eax
    inc     edx
    jmp     .j
.next_i:
    dec     ecx
    jmp     .i
.done:
    mov     eax, dword [r8]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

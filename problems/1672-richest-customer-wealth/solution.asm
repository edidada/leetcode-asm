; LeetCode 1672. Richest Customer Wealth
; int maximumWealth(int **accounts, int accountsSize, int *accountsColSize)
; 逐行求和，维护最大值。
;
; System V AMD64 ABI: rdi = accounts, esi = accountsSize, rdx = accountsColSize

default rel

section .text
global maximumWealth
maximumWealth:
    xor     eax, eax                ; best
    xor     ecx, ecx                ; row index

.outer:
    cmp     ecx, esi
    jge     .done
    mov     r8, qword [rdi + rcx*8] ; row pointer
    mov     r9d, dword [rdx + rcx*4] ; column count
    xor     r10d, r10d              ; row sum
    xor     r11d, r11d              ; column index

.inner:
    cmp     r11d, r9d
    jge     .row_done
    add     r10d, dword [r8 + r11*4]
    inc     r11d
    jmp     .inner

.row_done:
    cmp     r10d, eax
    cmovg   eax, r10d
    inc     ecx
    jmp     .outer

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

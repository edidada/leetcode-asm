; LeetCode 119. Pascal's Triangle II
; int *getRow(int rowIndex, int *returnSize)
; 同一块静态缓冲上逐行原地滚动：先补行尾 1，再从后往前累加左上角的值。
;
; System V AMD64 ABI

default rel

section .bss
align 4
pascal_row:
    resd 40

section .text
global getRow
getRow:
    lea     r8, [rel pascal_row]
    mov     dword [r8], 1
    mov     dword [rsi], edi
    inc     dword [rsi]
    xor     ecx, ecx
.loop:
    cmp     ecx, edi
    jge     .done
    mov     edx, ecx
    inc     edx
    mov     dword [r8 + rdx * 4], 1
    mov     edx, ecx
.inner:
    cmp     edx, 0
    jle     .next_row
    mov     r9d, dword [r8 + rdx * 4 - 4]
    add     dword [r8 + rdx * 4], r9d
    dec     edx
    jmp     .inner
.next_row:
    inc     ecx
    jmp     .loop
.done:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

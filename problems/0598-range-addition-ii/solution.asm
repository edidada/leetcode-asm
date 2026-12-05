; LeetCode 598. Range Addition II
; int maxCount(int m, int n, int **ops, int opsSize, int *opsColSize)
; 所有操作的交集是 [0, minA) x [0, minB)，答案就是 minA * minB。
;
; System V AMD64 ABI: edi = m, esi = n, rdx = ops, ecx = opsSize

default rel

section .text
global maxCount
maxCount:
    mov     eax, edi                ; min a
    mov     r9d, esi                ; min b
    xor     r10d, r10d

.loop:
    cmp     r10d, ecx
    jge     .done
    mov     r11, qword [rdx + r10*8]
    mov     edi, dword [r11]
    mov     esi, dword [r11 + 4]
    cmp     edi, eax
    cmovl   eax, edi
    cmp     esi, r9d
    cmovl   r9d, esi
    inc     r10d
    jmp     .loop

.done:
    imul    eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

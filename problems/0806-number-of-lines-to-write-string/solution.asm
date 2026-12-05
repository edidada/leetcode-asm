; LeetCode 806. Number of Lines To Write String
; int *numberOfLines(int *widths, int widthsSize, char *s, int *returnSize)
; 每行最多 100 个单位宽度，模拟换行。
;
; System V AMD64 ABI: rdi = widths, esi = 26, rdx = s, rcx = returnSize

default rel

section .bss
align 4
lines_result:
    resd 2

section .text
global numberOfLines
numberOfLines:
    lea     r8, [rel lines_result]
    mov     dword [rcx], 2
    mov     eax, 1                  ; lines
    xor     r9d, r9d                ; current line width

.loop:
    movzx   r10d, byte [rdx]
    test    r10b, r10b
    jz      .done
    sub     r10d, 'a'
    mov     r11d, dword [rdi + r10*4]
    add     r9d, r11d
    cmp     r9d, 100
    jle     .next
    inc     eax
    mov     r9d, r11d
.next:
    inc     rdx
    jmp     .loop

.done:
    mov     dword [r8], eax
    mov     dword [r8 + 4], r9d
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

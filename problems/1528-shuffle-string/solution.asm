; LeetCode 1528. Shuffle String
; char *restoreString(char *s, int *indices, int n)
; 把 s[i] 放到结果缓冲区 indices[i] 的位置。
;
; System V AMD64 ABI: rdi = s, rsi = indices, edx = n, 返回值 rax

default rel

section .bss
restore_buffer:
    resb 101

section .text
global restoreString
restoreString:
    mov     r10d, edx
    lea     r8, [rel restore_buffer]
    xor     ecx, ecx

.loop:
    cmp     ecx, r10d
    jge     .done
    mov     eax, dword [rsi + rcx*4]
    mov     r9b, byte [rdi + rcx]
    mov     byte [r8 + rax], r9b
    inc     ecx
    jmp     .loop

.done:
    mov     byte [r8 + r10], 0
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

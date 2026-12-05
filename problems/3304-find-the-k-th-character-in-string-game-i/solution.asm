; LeetCode 3304. Find the K-th Character in String Game I
; char kthCharacter(int k)
; 从 "a" 开始，每次把「每个字符 +1」追加到串尾，返回第 k 个字符。
;
; System V AMD64 ABI: edi = k, 返回值 al

default rel

section .bss
char_buf:
    resb 1024

section .text
global kthCharacter
kthCharacter:
    lea     r9, [rel char_buf]
    mov     byte [r9], 'a'
    mov     ecx, 1                  ; 当前串长度

.grow:
    cmp     ecx, edi
    jge     .done
    xor     edx, edx

.copy:
    cmp     edx, ecx
    jge     .copied
    mov     al, byte [r9 + rdx]
    inc     al
    mov     r8d, edx
    add     r8d, ecx
    mov     byte [r9 + r8], al
    inc     edx
    jmp     .copy

.copied:
    add     ecx, ecx                ; 长度翻倍
    jmp     .grow

.done:
    lea     eax, [rdi - 1]
    movzx   eax, byte [r9 + rax]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

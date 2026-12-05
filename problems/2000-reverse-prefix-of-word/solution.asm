; LeetCode 2000. Reverse Prefix of Word
; char *reversePrefix(char *word, char ch)
; 找到 ch 第一次出现的位置，原地反转 [0, idx] 这一段。
;
; System V AMD64 ABI: rdi = word, esi = ch, 返回值 rax

default rel

section .text
global reversePrefix
reversePrefix:
    xor     ecx, ecx                ; 查找下标

.find:
    mov     al, byte [rdi + rcx]
    test    al, al
    jz      .not_found
    cmp     al, sil
    je      .reverse
    inc     ecx
    jmp     .find

.reverse:
    xor     edx, edx                ; left = 0
.rev_loop:
    cmp     edx, ecx
    jge     .done
    mov     al, byte [rdi + rdx]
    mov     r8b, byte [rdi + rcx]
    mov     byte [rdi + rdx], r8b
    mov     byte [rdi + rcx], al
    inc     edx
    dec     ecx
    jmp     .rev_loop

.done:
.not_found:
    mov     rax, rdi
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

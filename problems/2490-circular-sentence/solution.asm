; LeetCode 2490. Circular Sentence
; bool isCircularSentence(char *sentence)
; 每个空格前一个字符必须等于空格后一个字符；首字符必须等于末字符。
;
; System V AMD64 ABI: rdi = sentence, 返回值 eax (0/1)

default rel

section .text
global isCircularSentence
isCircularSentence:
    movzx   eax, byte [rdi]
    mov     r8d, eax                ; first character
    mov     r9d, eax                ; last non-space character
    xor     ecx, ecx

.loop:
    movzx   eax, byte [rdi + rcx]
    test    al, al
    jz      .end
    cmp     al, ' '
    je      .space
    mov     r9d, eax
    inc     ecx
    jmp     .loop

.space:
    movzx   edx, byte [rdi + rcx - 1]
    movzx   r10d, byte [rdi + rcx + 1]
    cmp     edx, r10d
    jne     .false
    inc     ecx
    jmp     .loop

.end:
    cmp     r8d, r9d
    jne     .false
    mov     eax, 1
    ret

.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

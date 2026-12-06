; LeetCode 3798. Largest Even Number
; char *largestEvenNumber(char *s)
; 偶数必须以 2 结尾，保留到最后一个字符 '2' 的前缀即为最大偶数；没有 '2' 时返回空串。
;
; System V AMD64 ABI

default rel

section .bss
align 8
le_out:
    resb 128

section .text
global largestEvenNumber
largestEvenNumber:
    lea     r8, [rel le_out]
    mov     byte [r8], 0
    xor     ecx, ecx
    mov     r9d, -1
.scan:
    movzx   eax, byte [rdi + rcx]
    test    al, al
    jz      .scan_done
    cmp     al, 50
    jne     .scan_next
    mov     r9d, ecx
.scan_next:
    inc     ecx
    jmp     .scan
.scan_done:
    cmp     r9d, 0
    jl      .done
    xor     ecx, ecx
.copy:
    cmp     ecx, r9d
    jg      .term
    mov     al, byte [rdi + rcx]
    mov     byte [r8 + rcx], al
    inc     ecx
    jmp     .copy
.term:
    mov     byte [r8 + rcx], 0
.done:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

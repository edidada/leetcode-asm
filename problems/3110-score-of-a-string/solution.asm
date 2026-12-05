; LeetCode 3110. Score of a String
; int scoreOfString(char *s)
; 累加相邻字符 ASCII 码之差的绝对值。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .text
global scoreOfString
scoreOfString:
    xor     eax, eax                    ; sum = 0
    xor     ecx, ecx                    ; i = 0

.loop:
    movzx   edx, byte [rdi + rcx]       ; s[i]
    test    edx, edx
    je      .done
    movzx   r8d, byte [rdi + rcx + 1]   ; s[i + 1]
    test    r8d, r8d
    je      .done
    sub     edx, r8d                    ; diff = s[i] - s[i + 1]
    mov     r9d, edx
    sar     r9d, 31                     ; sign mask
    xor     edx, r9d
    sub     edx, r9d                    ; |diff|
    add     eax, edx
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

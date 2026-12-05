; LeetCode 2351. First Letter to Appear Twice
; char repeatedCharacter(char *s)
; 统计每个字母出现次数，第一个计数达到 2 的字母即为答案。
;
; System V AMD64 ABI: rdi = s, 返回值 al/eax

default rel

section .bss
repeated_counts:
    resb 26

section .text
global repeatedCharacter
repeatedCharacter:
    lea     r8, [rel repeated_counts]
    xor     ecx, ecx
.zero:
    cmp     ecx, 26
    jge     .scan
    mov     byte [r8 + rcx], 0
    inc     ecx
    jmp     .zero

.scan:
    movzx   eax, byte [rdi]
    test    al, al
    jz      .not_found
    sub     eax, 'a'
    inc     byte [r8 + rax]
    cmp     byte [r8 + rax], 2
    je      .found
    inc     rdi
    jmp     .scan

.found:
    add     eax, 'a'
    ret

.not_found:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

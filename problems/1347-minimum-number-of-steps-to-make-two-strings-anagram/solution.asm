; LeetCode 1347. Minimum Number of Steps to Make Two Strings Anagram
; int minSteps(char *s, char *t)
; 统计每个字母在 s 与 t 中的出现次数之差。
; s 中多出来的字符数量就是需要替换的次数。
;
; System V AMD64 ABI: rdi = s, rsi = t, 返回值 eax

default rel

section .bss
align 4
anagram_counts:
    resd 26

section .text
global minSteps
minSteps:
    lea     r8, [rel anagram_counts]

    xor     ecx, ecx
    xor     eax, eax
.clear:
    cmp     ecx, 26
    jge     .scan_start
    mov     dword [r8 + rcx*4], eax
    inc     ecx
    jmp     .clear

.scan_start:
    xor     ecx, ecx
.scan:
    movzx   eax, byte [rdi + rcx]
    test    al, al
    jz      .sum_start
    sub     eax, 'a'
    inc     dword [r8 + rax*4]

    movzx   eax, byte [rsi + rcx]
    sub     eax, 'a'
    dec     dword [r8 + rax*4]

    inc     ecx
    jmp     .scan

.sum_start:
    xor     eax, eax
    xor     ecx, ecx
.sum:
    cmp     ecx, 26
    jge     .done
    mov     edx, dword [r8 + rcx*4]
    test    edx, edx
    jle     .next
    add     eax, edx
.next:
    inc     ecx
    jmp     .sum

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

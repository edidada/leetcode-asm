; LeetCode 1641. Count Sorted Vowel Strings
; int countVowelStrings(int n)
; 长度为 n、字符非递减的元音字符串数量等于 C(n+4, 4)。
; 直接计算 (n+1)(n+2)(n+3)(n+4) / 24。
;
; System V AMD64 ABI: edi = n, 返回值 eax

default rel

section .text
global countVowelStrings
countVowelStrings:
    mov     eax, edi
    inc     eax                     ; n + 1
    mov     ecx, eax
    inc     ecx                     ; n + 2
    imul    eax, ecx
    inc     ecx                     ; n + 3
    imul    eax, ecx
    inc     ecx                     ; n + 4
    imul    eax, ecx

    xor     edx, edx
    mov     esi, 24
    div     esi
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

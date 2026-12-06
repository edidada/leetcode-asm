; LeetCode 2063. Vowels of All Substrings
; long long countVowels(char *word)
; 统计每个元音对答案的贡献：位于下标 i 的元音出现在 (i+1)*(n-i) 个子串中。
;
; System V AMD64 ABI: rdi = word

default rel

section .text
global countVowels
countVowels:
    xor     r8d, r8d
.len_loop:
    cmp     byte [rdi + r8], 0
    je      .len_done
    inc     r8d
    jmp     .len_loop
.len_done:
    xor     rax, rax                ; total (64-bit)
    xor     ecx, ecx                ; i

.loop:
    cmp     ecx, r8d
    jge     .done
    mov     dl, byte [rdi + rcx]
    cmp     dl, 'a'
    je      .vowel
    cmp     dl, 'e'
    je      .vowel
    cmp     dl, 'i'
    je      .vowel
    cmp     dl, 'o'
    je      .vowel
    cmp     dl, 'u'
    je      .vowel
    cmp     dl, 'A'
    je      .vowel
    cmp     dl, 'E'
    je      .vowel
    cmp     dl, 'I'
    je      .vowel
    cmp     dl, 'O'
    je      .vowel
    cmp     dl, 'U'
    jne     .next

.vowel:
    lea     edx, [rcx + 1]
    movsxd  rdx, edx
    mov     r9d, r8d
    sub     r9d, ecx
    movsxd  r9, r9d
    imul    rdx, r9
    add     rax, rdx
.next:
    inc     ecx
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

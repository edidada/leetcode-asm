; LeetCode 3541. Find Most Frequent Vowel and Consonant
; int maxFreqSum(char *s)
; 统计每个字母出现次数，分别取元音和辅音的最大频率后相加。
;
; System V AMD64 ABI: rdi = s

default rel

section .text
global maxFreqSum
maxFreqSum:
    sub     rsp, 104                ; int counts[26]
    mov     r8, rdi                 ; s
    mov     rdi, rsp
    xor     eax, eax
    mov     ecx, 26
    rep     stosd

    xor     ecx, ecx
.count:
    movzx   eax, byte [r8 + rcx]
    test    al, al
    jz      .tally
    sub     eax, 'a'
    inc     dword [rsp + rax*4]
    inc     ecx
    jmp     .count

.tally:
    xor     r8d, r8d                ; max vowel frequency
    xor     r9d, r9d                ; max consonant frequency
    xor     ecx, ecx
.tloop:
    cmp     ecx, 26
    jge     .done
    mov     eax, dword [rsp + rcx*4]
    cmp     ecx, 0                  ; 'a'
    je      .vowel
    cmp     ecx, 4                  ; 'e'
    je      .vowel
    cmp     ecx, 8                  ; 'i'
    je      .vowel
    cmp     ecx, 14                 ; 'o'
    je      .vowel
    cmp     ecx, 20                 ; 'u'
    je      .vowel
    cmp     eax, r9d
    jle     .next
    mov     r9d, eax
    jmp     .next
.vowel:
    cmp     eax, r8d
    jle     .next
    mov     r8d, eax
.next:
    inc     ecx
    jmp     .tloop

.done:
    mov     eax, r8d
    add     eax, r9d
    add     rsp, 104
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

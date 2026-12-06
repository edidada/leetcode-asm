; LeetCode 2062. Count Vowel Substrings of a String
; int countVowelSubstrings(char *word)
; 枚举所有子串。固定左端点后向右扩展，遇到辅音立即停止；
; 用 5 位掩码记录五种元音，掩码等于 0x1F 时说明五个元音齐全。
;
; System V AMD64 ABI: rdi = word, 返回值 eax

default rel

section .text
global countVowelSubstrings
countVowelSubstrings:
    xor     esi, esi                ; n = strlen(word)
.len:
    cmp     byte [rdi + rsi], 0
    je      .len_done
    inc     esi
    jmp     .len
.len_done:
    xor     r8d, r8d                ; 答案
    xor     r9d, r9d                ; 左端点 i
.outer:
    cmp     r9d, esi
    jge     .done
    xor     r10d, r10d              ; 元音掩码
    mov     r11d, r9d               ; 右端点 j
.inner:
    cmp     r11d, esi
    jge     .next_i
    movzx   eax, byte [rdi + r11]
    cmp     al, 'a'
    je      .v0
    cmp     al, 'e'
    je      .v1
    cmp     al, 'i'
    je      .v2
    cmp     al, 'o'
    je      .v3
    cmp     al, 'u'
    je      .v4
    jmp     .next_i                 ; 辅音，当前左端点结束
.v0:
    xor     edx, edx
    jmp     .set
.v1:
    mov     edx, 1
    jmp     .set
.v2:
    mov     edx, 2
    jmp     .set
.v3:
    mov     edx, 3
    jmp     .set
.v4:
    mov     edx, 4
.set:
    mov     ecx, edx
    mov     eax, 1
    shl     eax, cl
    or      r10d, eax
    cmp     r10d, 31
    jne     .no_count
    inc     r8d
.no_count:
    inc     r11d
    jmp     .inner
.next_i:
    inc     r9d
    jmp     .outer
.done:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

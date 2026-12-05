; LeetCode 2255. Count Prefixes of a Given String
; int countPrefixes(char **words, int wordsSize, char *s)
; 对每个单词检查它是否是 s 的前缀：逐字符比较，单词先结束则匹配。
;
; System V AMD64 ABI: rdi = words, esi = wordsSize, rdx = s, 返回值 eax

default rel

section .text
global countPrefixes
countPrefixes:
    mov     r10, rdx                ; 保存 s 指针
    xor     eax, eax                ; 匹配计数
    test    esi, esi
    jle     .done
    xor     ecx, ecx                ; 单词下标

.outer:
    mov     r8, qword [rdi + rcx*8]
    xor     edx, edx                ; 字符下标

.check:
    mov     r9b, byte [r8 + rdx]    ; 单词字符
    test    r9b, r9b
    jz      .match                  ; 单词已全部匹配
    mov     r11b, byte [r10 + rdx]  ; s 字符
    cmp     r11b, r9b
    jne     .no
    inc     edx
    jmp     .check

.match:
    inc     eax
.no:
    inc     ecx
    cmp     ecx, esi
    jl      .outer

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

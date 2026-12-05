; LeetCode 2185. Counting Words With a Given Prefix
; int prefixCount(char **words, int wordsSize, char *pref)
; 对每个单词逐字符与 pref 比较，pref 先结束时说明匹配。
;
; System V AMD64 ABI: rdi = words, esi = wordsSize, rdx = pref, 返回值 eax

default rel

section .text
global prefixCount
prefixCount:
    mov     r10, rdx                ; 保存 pref 指针
    xor     eax, eax                ; 匹配计数
    test    esi, esi
    jle     .done
    xor     ecx, ecx                ; 单词下标

.outer:
    mov     r8, qword [rdi + rcx*8]
    xor     edx, edx                ; 字符下标

.check:
    mov     r9b, byte [r10 + rdx]   ; pref 字符
    test    r9b, r9b
    jz      .match                  ; pref 已结束
    mov     r11b, byte [r8 + rdx]   ; 单词字符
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

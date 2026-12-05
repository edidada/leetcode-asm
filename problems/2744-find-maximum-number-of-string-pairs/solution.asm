; LeetCode 2744. Find Maximum Number of String Pairs
; int maximumNumberOfStringPairs(char **words, int wordsSize)
; 枚举所有 i < j，若 words[i] 与 words[j] 互为反转（长度为 2）则计数。
;
; System V AMD64 ABI: rdi = words, esi = wordsSize, 返回值 eax

default rel

section .text
global maximumNumberOfStringPairs
maximumNumberOfStringPairs:
    xor     eax, eax                ; 配对数
    xor     ecx, ecx                ; i

.outer:
    cmp     ecx, esi
    jge     .done
    mov     r8, qword [rdi + rcx*8] ; words[i]
    mov     edx, ecx
    inc     edx                     ; j = i + 1

.inner:
    cmp     edx, esi
    jge     .next_i
    mov     r9, qword [rdi + rdx*8] ; words[j]
    mov     r10b, byte [r8]
    cmp     r10b, byte [r9 + 1]
    jne     .next_j
    mov     r10b, byte [r8 + 1]
    cmp     r10b, byte [r9]
    jne     .next_j
    inc     eax
.next_j:
    inc     edx
    jmp     .inner

.next_i:
    inc     ecx
    jmp     .outer

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

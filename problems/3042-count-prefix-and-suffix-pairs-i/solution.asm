; LeetCode 3042. Count Prefix and Suffix Pairs I
; int countPrefixSuffixPairs(char **words, int wordsSize)
; 枚举所有 i < j，检查 words[i] 同时是 words[j] 的前缀和后缀。
;
; System V AMD64 ABI: rdi = words, esi = wordsSize, 返回值 eax

default rel

section .text

; 判断 pattern 是否同时是 word 的前缀和后缀
; rdi = pattern, rsi = word, 返回 eax = 0/1
is_prefix_suffix:
    xor     ecx, ecx
.len_pattern:
    cmp     byte [rdi + rcx], 0
    je      .pattern_len
    inc     ecx
    jmp     .len_pattern
.pattern_len:
    xor     edx, edx
.len_word:
    cmp     byte [rsi + rdx], 0
    je      .word_len
    inc     edx
    jmp     .len_word
.word_len:
    cmp     ecx, edx
    jg      .no

    ; 比较前缀
    xor     r8d, r8d
.prefix:
    cmp     r8d, ecx
    jge     .suffix_setup
    mov     al, byte [rdi + r8]
    cmp     al, byte [rsi + r8]
    jne     .no
    inc     r8d
    jmp     .prefix

.suffix_setup:
    mov     r9d, edx
    sub     r9d, ecx                ; 后缀起始偏移
    xor     r8d, r8d
.suffix:
    cmp     r8d, ecx
    jge     .yes
    mov     al, byte [rdi + r8]
    lea     r10d, [r9 + r8]
    cmp     al, byte [rsi + r10]
    jne     .no
    inc     r8d
    jmp     .suffix

.yes:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

global countPrefixSuffixPairs
countPrefixSuffixPairs:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; words
    mov     r13d, esi               ; wordsSize
    xor     r14d, r14d              ; count
    xor     ebx, ebx                ; i = 0

.outer:
    cmp     ebx, r13d
    jge     .done
    lea     r15d, [rbx + 1]         ; j = i + 1

.inner:
    cmp     r15d, r13d
    jge     .next_i
    mov     rdi, qword [r12 + rbx*8]
    mov     rsi, qword [r12 + r15*8]
    call    is_prefix_suffix
    add     r14d, eax
    inc     r15d
    jmp     .inner

.next_i:
    inc     ebx
    jmp     .outer

.done:
    mov     eax, r14d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

; LeetCode 2559. Count Vowel Strings in Ranges
; int *vowelStrings(char **words, int wordsSize, int **queries,
;                   int queriesSize, int *queriesColSize, int *returnSize)
; 预处理前缀和：pref[i] 表示前 i 个单词中以元音开头且以元音结尾的个数。
; 每个查询 [l, r] 的答案即 pref[r + 1] - pref[l]。
;
; System V AMD64 ABI: rdi = words, esi = wordsSize, rdx = queries,
;                      ecx = queriesSize, r8 = queriesColSize, r9 = returnSize

default rel

section .bss
align 4
vs_pref:
    resd 100005
vs_res:
    resd 100005

section .rodata
; 下标为 字母 - 'a'，元音 a/e/i/o/u 处为 1
vowel_tab:
    db 1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0
    db 0, 0, 0, 0, 1, 0, 0, 0, 0, 0

section .text
global vowelStrings
vowelStrings:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi                ; words
    mov     r13d, esi               ; wordsSize
    mov     r14, rdx                ; queries
    mov     r15d, ecx               ; queriesSize
    mov     rbx, r8                 ; queriesColSize（本题不需要）
    mov     rbp, r9                 ; returnSize

    lea     r10, [rel vs_pref]
    mov     dword [r10], 0
    xor     ecx, ecx
.pref:
    cmp     ecx, r13d
    jge     .pref_done
    mov     rsi, qword [r12 + rcx*8]
    movzx   eax, byte [rsi]         ; 首字符
    mov     rdx, rsi
.find_end:
    cmp     byte [rdx], 0
    je      .end_found
    inc     rdx
    jmp     .find_end
.end_found:
    movzx   r8d, byte [rdx - 1]     ; 末字符
    lea     r9, [rel vowel_tab]
    sub     eax, 97
    cmp     eax, 25
    ja      .not_vowel
    cmp     byte [r9 + rax], 0
    je      .not_vowel
    sub     r8d, 97
    cmp     r8d, 25
    ja      .not_vowel
    cmp     byte [r9 + r8], 0
    je      .not_vowel
    mov     eax, dword [r10 + rcx*4]
    inc     eax
    mov     dword [r10 + rcx*4 + 4], eax
    jmp     .pref_next
.not_vowel:
    mov     eax, dword [r10 + rcx*4]
    mov     dword [r10 + rcx*4 + 4], eax
.pref_next:
    inc     ecx
    jmp     .pref
.pref_done:
    lea     r11, [rel vs_res]
    xor     ecx, ecx
.qloop:
    cmp     ecx, r15d
    jge     .qdone
    mov     rdx, qword [r14 + rcx*8]
    mov     eax, dword [rdx]        ; l
    mov     r8d, dword [rdx + 4]    ; r
    mov     r9d, dword [r10 + r8*4 + 4]
    sub     r9d, dword [r10 + rax*4]
    mov     dword [r11 + rcx*4], r9d
    inc     ecx
    jmp     .qloop
.qdone:
    mov     eax, r15d
    mov     dword [rbp], eax
    mov     rax, r11
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

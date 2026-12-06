; LeetCode 1967. Number of Strings That Appear as Substrings in Word
; int numOfStrings(char **patterns, int patternsSize, char *word)
; 对每个模式串在 word 中做朴素子串匹配，统计出现过的数量。
;
; System V AMD64 ABI: rdi = patterns, esi = patternsSize, rdx = word, 返回值 eax

default rel

section .text
global numOfStrings
numOfStrings:
    push    rbx
    push    r12

    xor     r8d, r8d                ; 答案
    xor     r9d, r9d                ; 模式串下标
.outer:
    cmp     r9d, esi
    jge     .done
    mov     r10, [rdi + r9*8]       ; 当前模式串
    xor     r11d, r11d              ; 模式串长度
.plen:
    cmp     byte [r10 + r11], 0
    je      .have_len
    inc     r11d
    jmp     .plen
.have_len:
    test    r11d, r11d
    jz      .found                  ; 空串总能匹配
    xor     ecx, ecx                ; 起始位置
.try:
    lea     rbx, [rdx + rcx]
    cmp     byte [rbx], 0
    je      .next
    xor     eax, eax                ; 匹配下标
.cmp:
    cmp     eax, r11d
    jge     .found
    mov     r12b, byte [rbx + rax]
    cmp     r12b, byte [r10 + rax]
    jne     .advance
    inc     eax
    jmp     .cmp
.advance:
    inc     ecx
    jmp     .try
.found:
    inc     r8d
.next:
    inc     r9d
    jmp     .outer
.done:
    mov     eax, r8d
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

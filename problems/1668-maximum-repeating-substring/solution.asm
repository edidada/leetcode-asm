; LeetCode 1668. Maximum Repeating Substring
; int maxRepeating(char *sequence, char *word)
; 对每个起点尝试匹配 word，并统计能连续重复多少次，取最大值。
;
; System V AMD64 ABI: rdi = sequence, rsi = word, 返回值 eax

default rel

section .text
global maxRepeating
maxRepeating:
    xor     r8d, r8d
.len_word:
    cmp     byte [rsi + r8], 0
    je      .have_len
    inc     r8d
    jmp     .len_word
.have_len:
    test    r8d, r8d
    jz      .zero

    xor     r9d, r9d                ; 起点
    xor     r10d, r10d              ; 最大重复次数
.outer:
    cmp     byte [rdi + r9], 0
    je      .done
    mov     r11d, r9d               ; 当前候选位置
    xor     ecx, ecx                ; 连续匹配次数
.try:
    xor     edx, edx                ; word 内下标
.compare:
    cmp     edx, r8d
    jge     .matched
    mov     eax, r11d
    add     eax, edx
    movzx   eax, byte [rdi + rax]
    cmp     al, byte [rsi + rdx]
    jne     .no_match
    inc     edx
    jmp     .compare
.matched:
    inc     ecx
    add     r11d, r8d
    jmp     .try
.no_match:
    cmp     ecx, r10d
    jle     .next
    mov     r10d, ecx
.next:
    inc     r9d
    jmp     .outer
.done:
    mov     eax, r10d
    ret
.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

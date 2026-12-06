; LeetCode 1754. Largest Merge Of Two Strings
; char *largestMerge(char *word1, char *word2)
; 双指针贪心：比较两个剩余后缀的字典序，取较大后缀的首字符；
; 后缀完全相等时取任意一个即可。结果写入静态缓冲区。
;
; System V AMD64 ABI: rdi = word1, rsi = word2, 返回值 rax

default rel

section .bss
largest_merge_buf:
    resb 6010

section .text
global largestMerge
largestMerge:
    push    rbx
    lea     r8, [rel largest_merge_buf]
    xor     ecx, ecx                ; i
    xor     edx, edx                ; j
    xor     r11d, r11d              ; k

.outer:
    mov     al, byte [rdi + rcx]
    mov     bl, byte [rsi + rdx]
    test    al, al
    jnz     .have_first
    test    bl, bl
    jz      .finish
    jmp     .take_second

.have_first:
    test    bl, bl
    jz      .take_first

    ; 比较 word1[i..] 与 word2[j..]
    mov     r9d, ecx
    mov     r10d, edx
.cmp:
    mov     al, byte [rdi + r9]
    mov     bl, byte [rsi + r10]
    cmp     al, bl
    jne     .decide
    test    al, al
    jz      .take_second           ; 两后缀完全相同，任取其一
    inc     r9d
    inc     r10d
    jmp     .cmp

.decide:
    ja      .take_first
    jmp     .take_second

.take_first:
    mov     al, byte [rdi + rcx]
    mov     byte [r8 + r11], al
    inc     ecx
    inc     r11d
    jmp     .outer

.take_second:
    mov     bl, byte [rsi + rdx]
    mov     byte [r8 + r11], bl
    inc     edx
    inc     r11d
    jmp     .outer

.finish:
    mov     byte [r8 + r11], 0
    mov     rax, r8
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

; LeetCode 139. Word Break
; bool wordBreak(char *s, char **wordDict, int wordDictSize)
; 设 dp[i] 表示前缀 s[0..i) 可切分，逐个单词检查 dp[i-len] 且后缀匹配。
;
; System V AMD64 ABI

default rel

section .bss
align 8
wb_dp:
    resb 512

section .text
global wordBreak
wordBreak:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdi
    mov     r12, rsi
    mov     r13d, edx
    xor     eax, eax
.slen:
    cmp     byte [rbx + rax], 0
    je      .slen_done
    inc     eax
    jmp     .slen
.slen_done:
    mov     r14d, eax
    lea     r15, [rel wb_dp]
    mov     ecx, r14d
    inc     ecx
    xor     eax, eax
.zloop:
    mov     byte [r15 + rax], 0
    inc     eax
    cmp     eax, ecx
    jl      .zloop
    mov     byte [r15], 1
    mov     r8d, 1
.outer:
    cmp     r8d, r14d
    jg      .fin
    xor     r9d, r9d
.wloop:
    cmp     r9d, r13d
    jge     .next_i
    mov     r10, qword [r12 + r9 * 8]
    xor     ecx, ecx
.wlen:
    cmp     byte [r10 + rcx], 0
    je      .wlen_done
    inc     ecx
    jmp     .wlen
.wlen_done:
    cmp     ecx, r8d
    jg      .w_next
    mov     eax, r8d
    sub     eax, ecx
    cmp     byte [r15 + rax], 0
    je      .w_next
    movsxd  r11, eax
    xor     edx, edx
.cmp:
    cmp     edx, ecx
    jge     .matched
    mov     al, byte [rbx + r11]
    cmp     al, byte [r10 + rdx]
    jne     .w_next
    inc     r11
    inc     edx
    jmp     .cmp
.matched:
    mov     byte [r15 + r8], 1
    jmp     .next_i
.w_next:
    inc     r9d
    jmp     .wloop
.next_i:
    inc     r8d
    jmp     .outer
.fin:
    movzx   eax, byte [r15 + r14]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

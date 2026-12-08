; LeetCode 3403. Find the Lexicographically Largest String From the Box I
; char *answerString(char *word, int numFriends)
; 切出的一段若从下标 i 开始，最多能取 n - (numFriends - 1) 个字符
; （要给其余 numFriends-1 段各留至少 1 个字符），即
;   len = min(n - i, n - numFriends + 1)。
; 枚举所有起点，取字典序最大的候选；公共前缀相同时更长的更大。
;
; System V AMD64 ABI: rdi = word, esi = numFriends

default rel

section .bss
as_buf:
    resb 10005

section .text
global answerString
answerString:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r15, rdi                    ; word
    xor     eax, eax
.slen:
    cmp     byte [r15 + rax], 0
    je      .slen_done
    inc     eax
    jmp     .slen
.slen_done:
    mov     r12d, eax                   ; n
    cmp     esi, 1
    jg      .general
    mov     rax, r15
    jmp     .out
.general:
    mov     r13d, r12d
    sub     r13d, esi
    inc     r13d                        ; L = n - numFriends + 1
    xor     ebx, ebx                    ; best 起点
    mov     r14d, r13d                  ; best 长度
    mov     ebp, 1                      ; 候选起点
.cand_loop:
    cmp     ebp, r12d
    jge     .copy
    mov     r9d, r12d
    sub     r9d, ebp                    ; n - i
    cmp     r9d, r13d
    jle     .len_ready
    mov     r9d, r13d                   ; len = min(n - i, L)
.len_ready:
    mov     r11d, r14d
    cmp     r9d, r11d
    jle     .cmp_len
    mov     r11d, r9d                   ; 比较长度 = min(len, best_len)
.cmp_len:
    xor     ecx, ecx
.cmp_loop:
    cmp     ecx, r11d
    jge     .prefix_equal
    lea     eax, [rbx + rcx]
    movzx   edx, byte [r15 + rax]       ; best 的字符
    lea     eax, [rbp + rcx]
    movzx   eax, byte [r15 + rax]       ; 候选的字符
    cmp     eax, edx
    jg      .better
    jl      .next_cand
    inc     ecx
    jmp     .cmp_loop
.prefix_equal:
    cmp     r9d, r14d
    jle     .next_cand                  ; 公共前缀相同，候选不比 best 长
.better:
    mov     ebx, ebp
    mov     r14d, r9d
.next_cand:
    inc     ebp
    jmp     .cand_loop
.copy:
    lea     rdx, [rel as_buf]
    xor     ecx, ecx
.copy_loop:
    cmp     ecx, r14d
    jge     .copy_done
    lea     eax, [rbx + rcx]
    movzx   eax, byte [r15 + rax]
    mov     byte [rdx + rcx], al
    inc     ecx
    jmp     .copy_loop
.copy_done:
    mov     byte [rdx + r14], 0
    mov     rax, rdx
.out:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

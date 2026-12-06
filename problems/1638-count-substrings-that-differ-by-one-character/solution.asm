; LeetCode 1638. Count Substrings That Differ by One Character
; int countSubstrings(char *s, char *t)
; 枚举 s、t 的起始位置，从中心向右扩展，统计恰好有一个字符不同的子串。
;
; System V AMD64 ABI: rdi = s, rsi = t, 返回值 eax

default rel

section .text
global countSubstrings
countSubstrings:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; s
    mov     r13, rsi                ; t

    xor     r14d, r14d
.len_s:
    cmp     byte [r12 + r14], 0
    je      .len_s_done
    inc     r14d
    jmp     .len_s

.len_s_done:
    xor     r15d, r15d
.len_t:
    cmp     byte [r13 + r15], 0
    je      .len_t_done
    inc     r15d
    jmp     .len_t

.len_t_done:
    xor     ebx, ebx                ; 答案
    xor     ecx, ecx                ; i
.outer_i:
    cmp     ecx, r14d
    jge     .done
    xor     edx, edx                ; j
.outer_j:
    cmp     edx, r15d
    jge     .next_i
    xor     r8d, r8d                ; 扩展长度 k
    xor     r9d, r9d                ; 不同字符数
.inner:
    mov     esi, ecx
    add     esi, r8d
    cmp     esi, r14d
    jge     .next_j
    mov     edi, edx
    add     edi, r8d
    cmp     edi, r15d
    jge     .next_j

    movzx   eax, byte [r12 + rsi]
    movzx   r11d, byte [r13 + rdi]
    cmp     eax, r11d
    je      .same
    inc     r9d
.same:
    cmp     r9d, 1
    je      .count
    jg      .next_j
    jmp     .advance
.count:
    inc     ebx
.advance:
    inc     r8d
    jmp     .inner

.next_j:
    inc     edx
    jmp     .outer_j
.next_i:
    inc     ecx
    jmp     .outer_i

.done:
    mov     eax, ebx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

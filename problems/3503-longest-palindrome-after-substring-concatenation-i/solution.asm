; LeetCode 3503. Longest Palindrome After Substring Concatenation I
; int longestPalindrome(char *s, char *t)
; s、t 长度不超过 30，枚举两串的所有子串（可为空），拼接后判断回文，取最大长度。
;
; System V AMD64 ABI: rdi = s, rsi = t

default rel

section .bss
align 1
lp_buf:
    resb 64

section .text
global longestPalindrome
longestPalindrome:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; s
    mov     r13, rsi                ; t
    lea     rbx, [rel lp_buf]

    ; 清空静态缓冲区
    xor     ecx, ecx
.clear_buf:
    cmp     ecx, 64
    jge     .clear_done
    mov     byte [rbx + rcx], 0
    inc     ecx
    jmp     .clear_buf
.clear_done:

    ; 求长度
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

    mov     ebp, 1                  ; 至少可以取一个字符
    xor     r8d, r8d                ; si
.si_loop:
    cmp     r8d, r14d
    jg      .done
    mov     r9d, r8d                ; sj
.sj_loop:
    cmp     r9d, r14d
    jg      .si_next
    xor     r10d, r10d              ; ti
.ti_loop:
    cmp     r10d, r15d
    jg      .sj_next
    mov     r11d, r10d              ; tj
.tj_loop:
    cmp     r11d, r15d
    jg      .ti_next

    mov     edx, r9d
    sub     edx, r8d                ; len(s 子串)
    mov     eax, r11d
    sub     eax, r10d               ; len(t 子串)
    add     edx, eax                ; 总长
    cmp     edx, ebp
    jle     .tj_next

    ; 拼接 s[si..sj) 与 t[ti..tj)
    xor     ecx, ecx                ; 写入位置
.copy_s:
    mov     eax, r9d
    sub     eax, r8d
    cmp     ecx, eax
    jge     .copy_t_start
    lea     esi, [r8d + ecx]
    movsxd  rsi, esi
    mov     al, [r12 + rsi]
    mov     [rbx + rcx], al
    inc     ecx
    jmp     .copy_s

.copy_t_start:
    xor     esi, esi
.copy_t:
    mov     eax, r11d
    sub     eax, r10d
    cmp     esi, eax
    jge     .built
    lea     eax, [r10d + esi]
    movsxd  rax, eax
    mov     al, [r13 + rax]
    mov     [rbx + rcx], al
    inc     ecx
    inc     esi
    jmp     .copy_t

.built:
    xor     ecx, ecx
    mov     esi, edx
    dec     esi
.pal:
    cmp     ecx, esi
    jge     .pal_ok
    mov     al, [rbx + rcx]
    cmp     al, [rbx + rsi]
    jne     .tj_next
    inc     ecx
    dec     esi
    jmp     .pal
.pal_ok:
    mov     ebp, edx

.tj_next:
    inc     r11d
    jmp     .tj_loop
.ti_next:
    inc     r10d
    jmp     .ti_loop
.sj_next:
    inc     r9d
    jmp     .sj_loop
.si_next:
    inc     r8d
    jmp     .si_loop

.done:
    mov     eax, ebp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

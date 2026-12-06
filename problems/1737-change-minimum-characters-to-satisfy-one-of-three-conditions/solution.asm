; LeetCode 1737. Change Minimum Characters to Satisfy One of Three Conditions
; int minCharacters(char *a, char *b)
; 统计两个字符串中 26 个字母的频次，分别计算三种条件的代价：
;   1. a 的所有字符都小于 b 的所有字符；
;   2. b 的所有字符都小于 a 的所有字符；
;   3. 两个字符串都只由同一个字母组成。
;
; System V AMD64 ABI: rdi = a, rsi = b, 返回值 eax

default rel

section .bss
align 4
mc_ca:
    resd 26
mc_cb:
    resd 26

section .text
global minCharacters
minCharacters:
    push    r12
    push    r13

    mov     r12, rdi                ; a
    mov     r13, rsi                ; b
    lea     r8, [rel mc_ca]
    lea     r9, [rel mc_cb]

    ; 清零两个计数数组
    mov     rdi, r8
    xor     eax, eax
    mov     ecx, 26
    rep stosd
    mov     rdi, r9
    mov     ecx, 26
    rep stosd

    ; 统计 a
    xor     ecx, ecx
.count_a:
    movzx   eax, byte [r12 + rcx]
    test    eax, eax
    jz      .done_a
    sub     eax, 'a'
    inc     dword [r8 + rax*4]
    inc     ecx
    jmp     .count_a
.done_a:
    mov     r10d, ecx               ; len(a)

    ; 统计 b
    xor     ecx, ecx
.count_b:
    movzx   eax, byte [r13 + rcx]
    test    eax, eax
    jz      .done_b
    sub     eax, 'a'
    inc     dword [r9 + rax*4]
    inc     ecx
    jmp     .count_b
.done_b:
    mov     r11d, ecx               ; len(b)

    ; 条件 3：统一成一个字母
    mov     esi, 0x7fffffff         ; best
    xor     ecx, ecx
.cond3:
    cmp     ecx, 26
    jge     .cond12
    mov     eax, r10d
    sub     eax, [r8 + rcx*4]
    mov     edi, r11d
    sub     edi, [r9 + rcx*4]
    add     eax, edi
    cmp     eax, esi
    jge     .c3_next
    mov     esi, eax
.c3_next:
    inc     ecx
    jmp     .cond3

.cond12:
    ; 阈值 t = -1：a 全部改到 t 以上，或 b 全部改到 t 以上
    cmp     r10d, esi
    jge     .t_minus1_b
    mov     esi, r10d
.t_minus1_b:
    cmp     r11d, esi
    jge     .t0
    mov     esi, r11d

.t0:
    xor     edi, edi                ; prefixA
    xor     edx, edx                ; prefixB
    xor     ecx, ecx                ; t = 0..25
.t_loop:
    cmp     ecx, 26
    jge     .done
    add     edi, [r8 + rcx*4]
    add     edx, [r9 + rcx*4]

    ; 条件 1：a <= t，b > t
    mov     eax, r10d
    sub     eax, edi
    add     eax, edx
    cmp     eax, esi
    jge     .cond2
    mov     esi, eax
.cond2:
    ; 条件 2：b <= t，a > t
    mov     eax, r11d
    sub     eax, edx
    add     eax, edi
    cmp     eax, esi
    jge     .t_next
    mov     esi, eax
.t_next:
    inc     ecx
    jmp     .t_loop

.done:
    mov     eax, esi
    pop     r13
    pop     r12
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

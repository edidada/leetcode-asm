; LeetCode 1417. Reformat The String
; char *reformat(char *s)
; 统计字母和数字数量，相差超过 1 时无法交替排列，返回空串；
; 否则按“多者在前”的规则交替写入字母与数字。
;
; System V AMD64 ABI: rdi = s, 返回值 rax = 结果字符串

default rel

section .bss
align 1
reformat_buffer:
    resb 1024

section .text
global reformat
reformat:
    lea     rsi, [rel reformat_buffer]
    xor     r8d, r8d                ; 字母数
    xor     r9d, r9d                ; 数字数
    xor     ecx, ecx
.count:
    movzx   eax, byte [rdi + rcx]
    test    al, al
    jz      .decide
    cmp     al, '0'
    jb      .letter_check
    cmp     al, '9'
    jbe     .count_digit
.letter_check:
    cmp     al, 'A'
    jb      .count_next
    cmp     al, 'Z'
    jbe     .count_letter
    cmp     al, 'a'
    jb      .count_next
    cmp     al, 'z'
    ja      .count_next
.count_letter:
    inc     r8d
    jmp     .count_next
.count_digit:
    inc     r9d
.count_next:
    inc     ecx
    jmp     .count

.decide:
    mov     eax, r8d
    sub     eax, r9d
    mov     edx, eax
    sar     edx, 31
    xor     eax, edx
    sub     eax, edx                ; |字母数 - 数字数|
    cmp     eax, 1
    jg      .empty
    cmp     r8d, r9d
    jl      .digit_first

    ; 字母在前：字母放偶数位，数字放奇数位
    xor     ecx, ecx                ; 字母序号
    xor     edx, edx                ; 数字序号
    xor     r10d, r10d              ; 扫描位置
    xor     r11d, r11d              ; 输出长度
.letter_first:
    movzx   eax, byte [rdi + r10]
    test    al, al
    jz      .terminate
    inc     r10d
    cmp     al, '0'
    jb      .lf_letter_check
    cmp     al, '9'
    jbe     .lf_digit
.lf_letter_check:
    cmp     al, 'A'
    jb      .letter_first
    cmp     al, 'Z'
    jbe     .lf_letter
    cmp     al, 'a'
    jb      .letter_first
    cmp     al, 'z'
    ja      .letter_first
.lf_letter:
    mov     r8d, eax
    mov     eax, ecx
    shl     eax, 1
    mov     byte [rsi + rax], r8b
    inc     ecx
    inc     r11d
    jmp     .letter_first
.lf_digit:
    mov     r8d, eax
    mov     eax, edx
    shl     eax, 1
    inc     eax
    mov     byte [rsi + rax], r8b
    inc     edx
    inc     r11d
    jmp     .letter_first

    ; 数字在前：数字放偶数位，字母放奇数位
.digit_first:
    xor     ecx, ecx                ; 字母序号
    xor     edx, edx                ; 数字序号
    xor     r10d, r10d
    xor     r11d, r11d
.digit_first_loop:
    movzx   eax, byte [rdi + r10]
    test    al, al
    jz      .terminate
    inc     r10d
    cmp     al, '0'
    jb      .df_letter_check
    cmp     al, '9'
    jbe     .df_digit
.df_letter_check:
    cmp     al, 'A'
    jb      .digit_first_loop
    cmp     al, 'Z'
    jbe     .df_letter
    cmp     al, 'a'
    jb      .digit_first_loop
    cmp     al, 'z'
    ja      .digit_first_loop
.df_letter:
    mov     r8d, eax
    mov     eax, ecx
    shl     eax, 1
    inc     eax
    mov     byte [rsi + rax], r8b
    inc     ecx
    inc     r11d
    jmp     .digit_first_loop
.df_digit:
    mov     r8d, eax
    mov     eax, edx
    shl     eax, 1
    mov     byte [rsi + rax], r8b
    inc     edx
    inc     r11d
    jmp     .digit_first_loop

.terminate:
    mov     byte [rsi + r11], 0
    mov     rax, rsi
    ret
.empty:
    mov     byte [rsi], 0
    mov     rax, rsi
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

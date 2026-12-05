; LeetCode 2299. Strong Password Checker II
; bool strongPasswordCheckerII(char *password)
; 检查长度 >= 8，且包含小写、大写、数字、特殊字符，并且没有相邻重复字符。
;
; System V AMD64 ABI: rdi = password, 返回值 eax

default rel

section .rodata
special_chars:
    db "!@#$%^&*()-+", 0

section .text
global strongPasswordCheckerII
strongPasswordCheckerII:
    xor     ecx, ecx                ; 下标 / 长度
    xor     r8d, r8d                ; 有小写
    xor     r9d, r9d                ; 有大写
    xor     r10d, r10d              ; 有数字
    xor     r11d, r11d              ; 有特殊字符

.loop:
    mov     al, byte [rdi + rcx]
    test    al, al
    jz      .check_length
    test    ecx, ecx
    jz      .classify
    mov     dl, byte [rdi + rcx - 1]
    cmp     al, dl
    je      .false                  ; 相邻字符相同

.classify:
    cmp     al, 'a'
    jb      .not_lower
    cmp     al, 'z'
    ja      .not_lower
    mov     r8d, 1
    jmp     .next
.not_lower:
    cmp     al, 'A'
    jb      .not_upper
    cmp     al, 'Z'
    ja      .not_upper
    mov     r9d, 1
    jmp     .next
.not_upper:
    cmp     al, '0'
    jb      .not_digit
    cmp     al, '9'
    ja      .not_digit
    mov     r10d, 1
    jmp     .next
.not_digit:
    lea     rsi, [rel special_chars]
    xor     edx, edx
.scan_special:
    cmp     byte [rsi + rdx], 0
    je      .next                   ; 不在特殊字符集合中
    cmp     al, byte [rsi + rdx]
    je      .is_special
    inc     edx
    jmp     .scan_special
.is_special:
    mov     r11d, 1

.next:
    inc     ecx
    jmp     .loop

.check_length:
    cmp     ecx, 8
    jl      .false
    test    r8d, r8d
    jz      .false
    test    r9d, r9d
    jz      .false
    test    r10d, r10d
    jz      .false
    test    r11d, r11d
    jz      .false
    mov     eax, 1
    ret

.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

; LeetCode 1556. Thousand Separator
; char *thousandSeparator(int n)
; 逐位取出十进制数字，从高位到低位每三位插入一个 '.'。
;
; System V AMD64 ABI: edi = n, 返回值 rax = 结果字符串

default rel

section .bss
align 1
thousand_buffer:
    resb 20

section .text
global thousandSeparator
thousandSeparator:
    lea     rsi, [rel thousand_buffer]
    mov     eax, edi
    test    eax, eax
    jnz     .extract
    mov     byte [rsi], '0'
    mov     byte [rsi + 1], 0
    mov     rax, rsi
    ret

.extract:
    sub     rsp, 16
    xor     ecx, ecx                ; 位数
    mov     r8d, 10
.ex_loop:
    xor     edx, edx
    div     r8d
    add     dl, '0'
    mov     byte [rsp + rcx], dl    ; 低位在前
    inc     ecx
    test    eax, eax
    jnz     .ex_loop

    mov     eax, ecx
    xor     edx, edx
    mov     r8d, 3
    div     r8d
    mov     r10d, edx               ; 第一组的大小
    test    r10d, r10d
    jnz     .have_first
    mov     r10d, 3
.have_first:
    mov     r11d, ecx
    dec     r11d                    ; 从最高位开始
    xor     r9d, r9d                ; 输出位置
    xor     r8d, r8d                ; 当前组已写数字数
.group_loop:
    cmp     r8d, r10d
    jne     .write_digit
    mov     byte [rsi + r9], '.'
    inc     r9d
    mov     r10d, 3
    xor     r8d, r8d
.write_digit:
    mov     al, byte [rsp + r11]
    mov     byte [rsi + r9], al
    inc     r9d
    dec     r11d
    inc     r8d
    test    r11d, r11d
    jns     .group_loop

    mov     byte [rsi + r9], 0
    mov     rax, rsi
    add     rsp, 16
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

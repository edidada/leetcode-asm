; LeetCode 1694. Reformat Phone Number
; char *reformatNumber(char *number)
; 提取所有数字，然后按 3 位一组输出；最后剩余 4 位时拆成 2+2。
;
; System V AMD64 ABI: rdi = number, 返回值 rax = 结果字符串

default rel

section .bss
align 1
phone_digits:
    resb 256
phone_result:
    resb 256

section .text
global reformatNumber
reformatNumber:
    lea     r8, [rel phone_digits]
    xor     r9d, r9d                ; 数字个数
    xor     ecx, ecx
.extract:
    movzx   eax, byte [rdi + rcx]
    test    al, al
    jz      .format
    cmp     al, '0'
    jb      .skip
    cmp     al, '9'
    ja      .skip
    mov     byte [r8 + r9], al
    inc     r9d
.skip:
    inc     ecx
    jmp     .extract

.format:
    lea     rsi, [rel phone_result]
    xor     r10d, r10d              ; 输出位置
    xor     r11d, r11d              ; 数字下标
.fmt_loop:
    mov     eax, r9d
    sub     eax, r11d               ; 剩余数字数
    cmp     eax, 4
    jle     .last_group
    mov     ecx, 3
    call    .copy_n
    mov     byte [rsi + r10], '-'
    inc     r10d
    jmp     .fmt_loop

.last_group:
    cmp     eax, 4
    je      .four
    mov     ecx, eax
    call    .copy_n
    jmp     .terminate

.four:
    mov     ecx, 2
    call    .copy_n
    mov     byte [rsi + r10], '-'
    inc     r10d
    mov     ecx, 2
    call    .copy_n

.terminate:
    mov     byte [rsi + r10], 0
    mov     rax, rsi
    ret

; 复制 ecx 个数字，自动推进 r10 / r11
.copy_n:
    test    ecx, ecx
    jz      .copy_done
.copy_loop:
    mov     dl, byte [r8 + r11]
    mov     byte [rsi + r10], dl
    inc     r11d
    inc     r10d
    dec     ecx
    jnz     .copy_loop
.copy_done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

; LeetCode 2520. Count the Digits That Divide a Number
; int countDigits(int num)
; 逐位取出 num 的每一位，统计能整除 num 的位数。
;
; System V AMD64 ABI: edi = num, 返回值 eax

default rel

section .text
global countDigits
countDigits:
    xor     r8d, r8d                ; count = 0
    mov     eax, edi                ; 剩余待处理数字
    mov     r9d, 10

.loop:
    test    eax, eax
    jz      .done
    xor     edx, edx
    div     r9d                     ; eax = 商, edx = 当前位
    mov     r10d, edx               ; digit
    mov     r11d, eax               ; 暂存商
    test    r10d, r10d
    jz      .next                   ; 数字 0 不能整除任何数
    mov     eax, edi
    xor     edx, edx
    div     r10d                    ; edx = num % digit
    test    edx, edx
    jnz     .next
    inc     r8d

.next:
    mov     eax, r11d
    jmp     .loop

.done:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

; LeetCode 2180. Count Integers With Even Digit Sum
; int countEven(int num)
; 枚举 1..num，计算每个数的数位和，统计数位和为偶数的个数。
;
; System V AMD64 ABI: edi = num, 返回值 eax

default rel

section .text
global countEven
countEven:
    xor     r10d, r10d              ; 答案计数
    mov     ecx, 1                  ; i = 1

.outer:
    cmp     ecx, edi
    jg      .done
    mov     r9d, ecx                ; 临时值
    xor     r8d, r8d                ; 数位和

.digits:
    mov     eax, r9d
    xor     edx, edx
    mov     r11d, 10
    div     r11d                    ; eax = 商, edx = 余数
    add     r8d, edx
    mov     r9d, eax
    test    r9d, r9d
    jnz     .digits

    test    r8d, 1
    jnz     .next
    inc     r10d
.next:
    inc     ecx
    jmp     .outer

.done:
    mov     eax, r10d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

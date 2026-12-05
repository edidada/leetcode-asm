; LeetCode 1716. Calculate Money in Leetcode Bank
; int totalMoney(int n)
; 按完整周计算：第 w 周每天存 w..w+6，合计 7w+21；
; 余下的天数从下一周的 w 开始逐日累加。
;
; System V AMD64 ABI: edi = n

default rel

section .text
global totalMoney
totalMoney:
    mov     eax, edi
    xor     edx, edx
    mov     ecx, 7
    div     ecx                     ; eax = full weeks, edx = remainder
    mov     r8d, eax
    lea     r9d, [rax + 1]
    imul    r8d, r9d
    shr     r8d, 1                  ; weeks * (weeks + 1) / 2
    imul    r8d, r8d, 7             ; * 7
    lea     r9d, [rax + rax*2]
    imul    r9d, r9d, 7             ; 21 * weeks
    add     r8d, r9d

    ; 余下 rem 天：week = weeks + 1，存款为 week .. week + rem - 1
    lea     r10d, [rax + 1]
    imul    r10d, edx
    add     r8d, r10d
    mov     r11d, edx
    dec     r11d
    imul    r11d, edx
    shr     r11d, 1
    add     r8d, r11d

    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

; LeetCode 1742. Maximum Number of Balls in a Box
; int countBalls(int lowLimit, int highLimit)
; 统计每个盒子（球编号的数位和）中的球数，返回最大值。
;
; System V AMD64 ABI: edi = lowLimit, esi = highLimit

default rel

section .bss
align 4
ball_counts:
    resd 128

section .text
global countBalls
countBalls:
    lea     r8, [rel ball_counts]
    xor     ecx, ecx
    xor     eax, eax

.zero:
    cmp     ecx, 128
    jge     .setup
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    jmp     .zero

.setup:
    mov     r9d, edi                ; current ball number
    xor     r11d, r11d              ; max count

.outer:
    cmp     r9d, esi
    jg      .done
    mov     eax, r9d
    xor     r10d, r10d              ; digit sum

.digits:
    xor     edx, edx
    mov     ecx, 10
    div     ecx
    add     r10d, edx
    test    eax, eax
    jnz     .digits

    inc     dword [r8 + r10*4]
    mov     eax, dword [r8 + r10*4]
    cmp     eax, r11d
    cmovg   r11d, eax
    inc     r9d
    jmp     .outer

.done:
    mov     eax, r11d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

; LeetCode 1189. Maximum Number of Balloons
; int maxNumberOfBalloons(char *text)
; 统计字母频次，答案取 b、a、n 的计数与 l、o 计数的一半中的最小值。
;
; System V AMD64 ABI

default rel

section .bss
align 4
mb_cnt:
    resd 128

section .text
global maxNumberOfBalloons
maxNumberOfBalloons:
    lea     r8, [rel mb_cnt]
    xor     ecx, ecx
.clr:
    mov     dword [r8 + rcx * 4], 0
    inc     ecx
    cmp     ecx, 128
    jl      .clr
    xor     ecx, ecx
.cnt:
    movzx   eax, byte [rdi + rcx]
    test    al, al
    jz      .calc
    inc     dword [r8 + rax * 4]
    inc     ecx
    jmp     .cnt
.calc:
    mov     eax, dword [r8 + 98 * 4]
    mov     ecx, dword [r8 + 97 * 4]
    cmp     ecx, eax
    jge     .min_a
    mov     eax, ecx
.min_a:
    mov     ecx, dword [r8 + 110 * 4]
    cmp     ecx, eax
    jge     .min_n
    mov     eax, ecx
.min_n:
    mov     ecx, dword [r8 + 108 * 4]
    shr     ecx, 1
    cmp     ecx, eax
    jge     .min_l
    mov     eax, ecx
.min_l:
    mov     ecx, dword [r8 + 111 * 4]
    shr     ecx, 1
    cmp     ecx, eax
    jge     .done
    mov     eax, ecx
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

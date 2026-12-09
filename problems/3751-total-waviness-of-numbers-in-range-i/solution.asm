; LeetCode 3751. Total Waviness of Numbers in Range I
; int totalWaviness(int num1, int num2)
; 逐个数字拆位，统计严格大于/小于相邻两位的内部数字个数。
;
; System V AMD64 ABI: edi = num1, esi = num2

default rel

section .bss
align 4
wdigits:    resd 12

section .text
global totalWaviness
totalWaviness:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edi               ; num1
    mov     r13d, esi               ; num2
    lea     r14, [rel wdigits]
    xor     ebx, ebx                ; 总和
    mov     ecx, r12d
.outer:
    cmp     ecx, r13d
    jg      .done
    mov     eax, ecx
    xor     r15d, r15d              ; 位数
.ext:
    xor     edx, edx
    mov     r8d, 10
    div     r8d
    mov     dword [r14 + r15*4], edx
    inc     r15d
    test    eax, eax
    jnz     .ext

    mov     edx, 1
.digit:
    mov     eax, r15d
    sub     eax, 1
    cmp     edx, eax
    jge     .next_num
    mov     eax, dword [r14 + rdx*4]
    mov     r8d, dword [r14 + rdx*4 - 4]
    mov     r9d, dword [r14 + rdx*4 + 4]
    cmp     eax, r8d
    jle     .valley
    cmp     eax, r9d
    jle     .valley
    inc     ebx
    jmp     .dnext
.valley:
    cmp     eax, r8d
    jge     .dnext
    cmp     eax, r9d
    jge     .dnext
    inc     ebx
.dnext:
    inc     edx
    jmp     .digit

.next_num:
    inc     ecx
    jmp     .outer

.done:
    mov     eax, ebx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

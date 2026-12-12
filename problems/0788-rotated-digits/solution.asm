; LeetCode 788. Rotated Digits
; int rotatedDigits(int n)
;
; 逐个数检查十进制各位：出现 3/4/7 即无效；出现 2/5/6/9 才算“变成不同的数”。

section .text
global rotatedDigits
rotatedDigits:
    xor     r8d, r8d           ; 计数
    mov     ecx, 1
.num:
    cmp     ecx, edi
    jg      .done
    mov     eax, ecx
    xor     r9d, r9d           ; 是否含 2/5/6/9
.digit:
    xor     edx, edx
    mov     r10d, 10
    div     r10d
    ; eax=商, edx=位
    cmp     edx, 3
    je      .bad
    cmp     edx, 4
    je      .bad
    cmp     edx, 7
    je      .bad
    cmp     edx, 2
    je      .mark
    cmp     edx, 5
    je      .mark
    cmp     edx, 6
    je      .mark
    cmp     edx, 9
    jne     .next_d
.mark:
    mov     r9d, 1
.next_d:
    test    eax, eax
    jnz     .digit
    test    r9d, r9d
    jz      .skip
    inc     r8d
.skip:
    inc     ecx
    jmp     .num
.bad:
    inc     ecx
    jmp     .num
.done:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
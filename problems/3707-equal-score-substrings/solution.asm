; LeetCode 3707. Equal Score Substrings
; bool scoreBalance(char *s)
; 先求总分，再从左累加，检查是否存在前缀分数等于总分的一半。
;
; System V AMD64 ABI: rdi = s

default rel

section .text
global scoreBalance
scoreBalance:
    xor     r8d, r8d                ; 总分
    mov     rsi, rdi
.sumall:
    movzx   eax, byte [rsi]
    test    eax, eax
    jz      .prefix
    sub     eax, 96                 ; 'a' = 1
    add     r8d, eax
    inc     rsi
    jmp     .sumall

.prefix:
    xor     ecx, ecx                ; 前缀分数
    mov     rsi, rdi
    mov     edx, r8d
    shr     edx, 1                  ; 总分一半
.loop:
    movzx   eax, byte [rsi]
    test    eax, eax
    jz      .false
    sub     eax, 96
    add     ecx, eax
    inc     rsi
    movzx   r9d, byte [rsi]         ; 右半必须非空
    test    r9d, r9d
    jz      .false
    cmp     ecx, edx
    je      .true
    jmp     .loop

.true:
    mov     eax, 1
    ret
.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

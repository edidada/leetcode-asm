; LeetCode 1680. Concatenation of Consecutive Binary Numbers
; int concatenatedBinary(int n)
; 依次把 1..n 的二进制表示拼接到结果后面。
; 用 bsr 求当前数字的位长，结果左移该位长后加上当前数字，并取模 1e9+7。
;
; System V AMD64 ABI: edi = n, 返回值 eax

default rel

section .text
global concatenatedBinary
concatenatedBinary:
    mov     r8d, edi                ; n
    mov     r9d, 1000000007         ; MOD
    xor     r10, r10                ; result
    mov     r11d, 1                 ; i = 1

.loop:
    cmp     r11d, r8d
    jg      .done
    bsr     eax, r11d
    mov     ecx, eax
    inc     ecx                     ; 位长
    shl     r10, cl
    add     r10, r11

    mov     rax, r10
    xor     edx, edx
    div     r9
    mov     r10, rdx                ; result %= MOD

    inc     r11d
    jmp     .loop

.done:
    mov     eax, r10d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

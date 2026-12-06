; LeetCode 1545. Find Kth Bit in Nth Binary String
; char findKthBit(int n, int k)
; S(n) = S(n-1) + '1' + reverse(invert(S(n-1)))。不断把 k 映射到左半部分或
; 翻转后的右半部分，同时记录是否处于反转状态，迭代到 n == 1。
;
; System V AMD64 ABI: edi = n, esi = k

default rel

section .text
global findKthBit
findKthBit:
    xor     r8d, r8d                ; 反转标记
.loop:
    cmp     edi, 1
    jle     .base
    mov     ecx, edi
    dec     ecx
    mov     r9d, 1
    shl     r9d, cl                 ; mid = 2^(n-1)
    lea     r10d, [r9*2 - 1]        ; len = 2^n - 1
    cmp     esi, r9d
    je      .middle
    jl      .first_half
    mov     eax, r10d
    sub     eax, esi
    inc     eax                     ; k' = len - k + 1
    mov     esi, eax
    xor     r8d, 1                  ; 右半部分需要反转
    dec     edi
    jmp     .loop
.first_half:
    dec     edi
    jmp     .loop

.middle:
    mov     eax, '1'
    test    r8d, r8d
    jz      .ret
    mov     eax, '0'
    jmp     .ret

.base:
    mov     eax, '0'
    test    r8d, r8d
    jz      .ret
    mov     eax, '1'
.ret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

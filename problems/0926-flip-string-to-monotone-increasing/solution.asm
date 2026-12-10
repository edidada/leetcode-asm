; LeetCode 926. Flip String to Monotone Increasing
; int minFlipsMonoIncr(char* s)
;
; 扫描时 flips 记录“把已见 0 全翻成 1”的花费，ones 记录已见 1 的个数；
; 每步 flips = min(flips, ones) 即为最优前缀代价。

section .text
global minFlipsMonoIncr
minFlipsMonoIncr:
    xor     r8d, r8d           ; flips
    xor     r9d, r9d           ; ones
    xor     ecx, ecx
.loop:
    movzx   eax, byte [rdi + rcx]
    test    eax, eax
    jz      .done
    cmp     eax, '1'
    jne     .zero
    inc     r9d
    jmp     .upd
.zero:
    inc     r8d
.upd:
    cmp     r9d, r8d
    jge     .n
    mov     r8d, r9d
.n:
    inc     ecx
    jmp     .loop
.done:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
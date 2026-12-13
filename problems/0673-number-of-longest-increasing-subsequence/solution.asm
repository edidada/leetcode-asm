; LeetCode 673. Number of Longest Increasing Subsequence
; int findNumberOfLIS(int *nums, int numsSize)
; len[i] / cnt[i] 交错放在一块数组里（stride 8：+0 长度、+4 计数）。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global findNumberOfLIS
findNumberOfLIS:
    test    esi, esi
    jle     .zero
    lea     r10, [rel arr673]
    xor     ecx, ecx
.init:
    cmp     ecx, esi
    jge     .dp
    movsxd  rax, ecx
    mov     dword [r10 + rax*8], 1
    mov     dword [r10 + rax*8 + 4], 1
    inc     ecx
    jmp     .init
.dp:
    mov     ecx, 1
.outer:
    cmp     ecx, esi
    jge     .agg
    xor     r8d, r8d
.inner:
    cmp     r8d, ecx
    jge     .nexti
    movsxd  rax, ecx
    movsxd  r9, r8d
    mov     r11d, [rdi + rax*4]
    cmp     r11d, [rdi + r9*4]
    jle     .nextj
    mov     r11d, [r10 + r9*8]
    inc     r11d
    cmp     r11d, [r10 + rax*8]
    jl      .nextj
    jg      .repl
    mov     r9d, [r10 + r9*8 + 4]
    add     [r10 + rax*8 + 4], r9d
    jmp     .nextj
.repl:
    mov     [r10 + rax*8], r11d
    mov     r9d, [r10 + r9*8 + 4]
    mov     [r10 + rax*8 + 4], r9d
.nextj:
    inc     r8d
    jmp     .inner
.nexti:
    inc     ecx
    jmp     .outer
.agg:
    xor     r8d, r8d
    xor     ecx, ecx
.m1:
    cmp     ecx, esi
    jge     .m2s
    movsxd  rax, ecx
    mov     r9d, [r10 + rax*8]
    cmp     r9d, r8d
    jle     .m1n
    mov     r8d, r9d
.m1n:
    inc     ecx
    jmp     .m1
.m2s:
    xor     eax, eax
    xor     ecx, ecx
.m2:
    cmp     ecx, esi
    jge     .done
    movsxd  r9, ecx
    cmp     [r10 + r9*8], r8d
    jne     .m2n
    add     eax, [r10 + r9*8 + 4]
.m2n:
    inc     ecx
    jmp     .m2
.done:
    ret
.zero:
    xor     eax, eax
    ret

section .bss
arr673: resd 4096

section .note.GNU-stack noalloc noexec nowrite progbits
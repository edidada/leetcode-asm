; LeetCode 1010. Pairs of Songs With Total Durations Divisible by 60
; int numPairsDivisibleBy60(int* time, int timeSize)
;
; 按模 60 分组计数，当前余数 r 的配对余数是 (60-r)%60。

section .bss
align 4
mods: resd 60

section .text
global numPairsDivisibleBy60
numPairsDivisibleBy60:
    push    rbx
    mov     rbx, rdi
    lea     rdi, [rel mods]
    xor     eax, eax
    mov     ecx, 60
    rep stosd
    mov     r8d, esi
    xor     r9d, r9d
    xor     r10d, r10d
.l:
    cmp     r9d, r8d
    jge     .d
    movsxd  rax, r9d
    mov     eax, [rbx + rax*4]
    xor     edx, edx
    mov     ecx, 60
    div     ecx
    mov     ecx, 60
    sub     ecx, edx
    cmp     ecx, 60
    jne     .k
    xor     ecx, ecx
.k:
    movsxd  rcx, ecx
    lea     rsi, [rel mods]
    add     r10d, [rsi + rcx*4]
    movsxd  rdx, edx
    inc     dword [rsi + rdx*4]
    inc     r9d
    jmp     .l
.d:
    mov     eax, r10d
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
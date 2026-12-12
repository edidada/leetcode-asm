; LeetCode 3889. Mirror Frequency Distance
; int mirrorFrequency(char *s)
; 统计 26 个小写字母与 10 个数字各出现多少次，再对 13 个字母镜像对
; (a,z)...(m,n) 和 5 个数字镜像对 (0,9)...(4,5) 累加频次差的绝对值。
;
; System V AMD64 ABI: rdi = s

default rel

section .bss
align 8
mf_freq:    resd 36

section .text
global mirrorFrequency
mirrorFrequency:
    lea     r8, [rel mf_freq]
    xor     ecx, ecx
.clear:
    cmp     ecx, 36
    jge     .count
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    jmp     .clear
.count:
    xor     ecx, ecx
.walk:
    movzx   eax, byte [rdi + rcx]
    test    eax, eax
    jz      .sum
    cmp     eax, 48
    jl      .alpha
    cmp     eax, 57
    jg      .alpha
    sub     eax, 48
    add     eax, 26
    jmp     .bump
.alpha:
    sub     eax, 97
.bump:
    movsxd  rdx, eax
    inc     dword [r8 + rdx*4]
    inc     ecx
    jmp     .walk
.sum:
    xor     eax, eax                ; 答案
    xor     ecx, ecx
.letters:
    cmp     ecx, 13
    jge     .digits
    movsxd  rdx, ecx
    mov     r9d, [r8 + rdx*4]
    mov     r10d, 25
    sub     r10d, ecx
    movsxd  r10, r10d
    mov     r11d, [r8 + r10*4]
    sub     r9d, r11d
    jns     .ladd
    neg     r9d
.ladd:
    add     eax, r9d
    inc     ecx
    jmp     .letters
.digits:
    xor     ecx, ecx
.dloop:
    cmp     ecx, 5
    jge     .done
    lea     edx, [rcx + 26]
    movsxd  rdx, edx
    mov     r9d, [r8 + rdx*4]
    mov     r10d, 9
    sub     r10d, ecx
    add     r10d, 26
    movsxd  r10, r10d
    mov     r11d, [r8 + r10*4]
    sub     r9d, r11d
    jns     .dadd
    neg     r9d
.dadd:
    add     eax, r9d
    inc     ecx
    jmp     .dloop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
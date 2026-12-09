; LeetCode 3941. Password Strength
; int passwordStrength(char *password)
; 26+26+10+4 个类别用位图去重，最后按 1/2/3/5 分累计。
;
; System V AMD64 ABI: rdi = password

default rel

section .bss
align 8
pw_seen:    resb 66                 ; 0-25 小写, 26-51 大写, 52-61 数字, 62-65 特殊

section .text
global passwordStrength
passwordStrength:
    lea     r8, [rel pw_seen]
    xor     ecx, ecx
.clear:
    cmp     ecx, 66
    jge     .scan
    mov     byte [r8 + rcx], 0
    inc     ecx
    jmp     .clear
.scan:
    xor     ecx, ecx
.walk:
    movzx   eax, byte [rdi + rcx]
    test    eax, eax
    jz      .sum
    cmp     eax, 97
    jl      .upper
    cmp     eax, 122
    jg      .upper
    sub     eax, 97
    jmp     .mark
.upper:
    cmp     eax, 65
    jl      .digit
    cmp     eax, 90
    jg      .digit
    sub     eax, 65
    add     eax, 26
    jmp     .mark
.digit:
    cmp     eax, 48
    jl      .spec
    cmp     eax, 57
    jg      .spec
    sub     eax, 48
    add     eax, 52
    jmp     .mark
.spec:
    cmp     eax, 33                 ; '!'
    je      .s0
    cmp     eax, 64                 ; '@'
    je      .s1
    cmp     eax, 35                 ; '#'
    je      .s2
    cmp     eax, 36                 ; '$'
    je      .s3
    jmp     .cont
.s0:
    mov     eax, 62
    jmp     .mark
.s1:
    mov     eax, 63
    jmp     .mark
.s2:
    mov     eax, 64
    jmp     .mark
.s3:
    mov     eax, 65
.mark:
    movsxd  rdx, eax
    mov     byte [r8 + rdx], 1
.cont:
    inc     ecx
    jmp     .walk
.sum:
    xor     eax, eax
    xor     ecx, ecx
.lower:
    cmp     ecx, 26
    jge     .upper2
    movsxd  rdx, ecx
    cmp     byte [r8 + rdx], 0
    je      .lnext
    inc     eax
.lnext:
    inc     ecx
    jmp     .lower
.upper2:
    xor     ecx, ecx
.uloop:
    cmp     ecx, 26
    jge     .digits2
    lea     edx, [rcx + 26]
    movsxd  rdx, edx
    cmp     byte [r8 + rdx], 0
    je      .unext
    add     eax, 2
.unext:
    inc     ecx
    jmp     .uloop
.digits2:
    xor     ecx, ecx
.dloop:
    cmp     ecx, 10
    jge     .spec2
    lea     edx, [rcx + 52]
    movsxd  rdx, edx
    cmp     byte [r8 + rdx], 0
    je      .dnext
    add     eax, 3
.dnext:
    inc     ecx
    jmp     .dloop
.spec2:
    xor     ecx, ecx
.sloop:
    cmp     ecx, 4
    jge     .done
    lea     edx, [rcx + 62]
    movsxd  rdx, edx
    cmp     byte [r8 + rdx], 0
    je      .snext
    add     eax, 5
.snext:
    inc     ecx
    jmp     .sloop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
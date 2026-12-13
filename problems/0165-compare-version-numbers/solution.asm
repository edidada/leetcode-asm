; LeetCode 165. Compare Version Numbers
; int compareVersion(char *version1, char *version2)
;
; 逐段解析数字（忽略前导零），逐段比较，缺段按 0 处理。

default rel

section .text

global compareVersion
compareVersion:
.loop:
    xor     r8d, r8d
.n1:
    movzx   ecx, byte [rdi]
    cmp     ecx, 48
    jb      .n1d
    cmp     ecx, 57
    ja      .n1d
    imul    r8d, r8d, 10
    sub     ecx, 48
    add     r8d, ecx
    inc     rdi
    jmp     .n1
.n1d:
    cmp     byte [rdi], 46
    jne     .n1e
    inc     rdi
.n1e:
    xor     r9d, r9d
.n2:
    movzx   ecx, byte [rsi]
    cmp     ecx, 48
    jb      .n2d
    cmp     ecx, 57
    ja      .n2d
    imul    r9d, r9d, 10
    sub     ecx, 48
    add     r9d, ecx
    inc     rsi
    jmp     .n2
.n2d:
    cmp     byte [rsi], 46
    jne     .n2e
    inc     rsi
.n2e:
    cmp     r8d, r9d
    jl      .less
    jg      .more
    cmp     byte [rdi], 0
    jne     .loop
    cmp     byte [rsi], 0
    jne     .loop
    xor     eax, eax
    ret
.less:
    mov     eax, -1
    ret
.more:
    mov     eax, 1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
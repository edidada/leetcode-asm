; LeetCode 2938. Separate Black and White Balls
; long long minimumSteps(char* s)
;
default rel

section .text
global minimumSteps
minimumSteps:
    xor     ecx, ecx
.len:
    movsxd  r8, ecx
    cmp     byte [rdi + r8], 0
    je      .lend
    inc     ecx
    jmp     .len
.lend:
    xor     eax, eax
    xor     r9d, r9d
    dec     ecx
.l:
    test    ecx, ecx
    js      .ld
    movsxd  r8, ecx
    cmp     byte [rdi + r8], '0'
    jne     .one
    inc     r9d
    jmp     .nx
.one:
    movsxd  r9, r9d
    add     rax, r9
.nx:
    dec     ecx
    jmp     .l
.ld:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

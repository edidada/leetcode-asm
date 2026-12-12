; LeetCode 970. Powerful Integers
; int* powerfulIntegers(int x, int y, int bound, int* returnSize)
;
; 枚举 x^i 与 y^j（均不超过 bound）的所有组合，和不超过 bound 就收集去重。

%define MAXC 4096

section .bss
align 4
res:  resd MAXC
rcnt: resd 1

section .text
global powerfulIntegers
powerfulIntegers:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12d, edi          ; x
    mov     r13d, esi          ; y
    mov     r14d, edx          ; bound
    mov     r15, rcx           ; returnSize
    lea     rbx, [rel res]
    mov     dword [rel rcnt], 0

    mov     r8d, 1             ; xi
.xi:
    cmp     r8d, r14d
    jg      .xid
    mov     r9d, 1             ; yj
.yj:
    cmp     r9d, r14d
    jg      .yjd
    mov     eax, r8d
    add     eax, r9d
    cmp     eax, r14d
    jg      .ynext
    ; 去重插入
    lea     rsi, [rel rcnt]
    mov     ecx, [rsi]
    xor     edx, edx
.dup:
    cmp     edx, ecx
    jge     .add
    movsxd  rdi, edx
    cmp     [rbx + rdi*4], eax
    je      .ynext
    inc     edx
    jmp     .dup
.add:
    movsxd  rdi, ecx
    mov     [rbx + rdi*4], eax
    inc     ecx
    mov     [rsi], ecx
.ynext:
    ; yj *= y（y == 1 时跳出）
    cmp     r13d, 1
    je      .yjd
    mov     eax, r9d
    imul    eax, r13d
    mov     r9d, eax
    jmp     .yj
.yjd:
    cmp     r12d, 1
    je      .xid
    mov     eax, r8d
    imul    eax, r12d
    mov     r8d, eax
    jmp     .xi
.xid:
    lea     rsi, [rel rcnt]
    mov     eax, [rsi]
    mov     [r15], eax
    mov     rax, rbx
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
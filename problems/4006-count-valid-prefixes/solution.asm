; LeetCode 4006. Count Valid Prefixes
; int countValidPrefixes(char *s)
; 前缀能重排成 01 交替串，等价于 0 与 1 的个数差不超过 1。
;
; System V AMD64 ABI: rdi = s

default rel

section .text
global countValidPrefixes
countValidPrefixes:
    xor     ecx, ecx                ; 0 的个数
    xor     edx, edx                ; 1 的个数
    xor     r8d, r8d                ; 有效前缀数
.loop:
    movzx   eax, byte [rdi]
    test    eax, eax
    jz      .done
    cmp     eax, '1'
    je      .one
    inc     ecx
    jmp     .check
.one:
    inc     edx
.check:
    mov     r9d, ecx
    sub     r9d, edx
    mov     r10d, r9d
    neg     r10d
    cmp     r9d, 0
    jge     .absok
    mov     r9d, r10d
.absok:
    cmp     r9d, 1
    jg      .next
    inc     r8d
.next:
    inc     rdi
    jmp     .loop
.done:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
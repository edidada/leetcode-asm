; LeetCode 504. Base 7
; char *convertToBase7(int num)

default rel

section .data
buf504: times 16 db 0

section .text

global convertToBase7
convertToBase7:
    push    rbx
    movsxd  rax, edi
    xor     r8d, r8d
    test    rax, rax
    jns     .pos
    neg     rax
    mov     r8d, 1
.pos:
    lea     rbx, [rel buf504 + 15]
    mov     byte [rbx], 0
    mov     rcx, 7
    test    rax, rax
    jnz     .gen
    dec     rbx
    mov     byte [rbx], '0'
    jmp     .sign
.gen:
    dec     rbx
    xor     edx, edx
    div     rcx
    add     dl, '0'
    mov     [rbx], dl
    test    rax, rax
    jnz     .gen
.sign:
    test    r8d, r8d
    jz      .ret
    dec     rbx
    mov     byte [rbx], '-'
.ret:
    mov     rax, rbx
    pop     rbx
    ret
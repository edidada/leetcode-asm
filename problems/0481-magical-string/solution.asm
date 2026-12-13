; LeetCode 481. Magical String
; int magicalString(int n)
; 从 "122" 起步，用序列自身当作各段长度计数，向后追加交替的 1/2。
;
; System V AMD64 ABI: edi = n, 返回值 eax

default rel

section .text
global magicalString
magicalString:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12d, edi
    cmp     r12d, 3
    jg      .build
    mov     eax, 1
    jmp     .ret
.build:
    lea     r13, [rel s481]
    mov     byte [r13], 1
    mov     byte [r13 + 1], 2
    mov     byte [r13 + 2], 2
    mov     r14d, 2
    mov     r15d, 3
    mov     ebx, 1
.loop:
    cmp     r15d, r12d
    jge     .done
    movsxd  rax, r15d
    movzx   r8d, byte [r13 + rax - 1]
    mov     r9d, 3
    sub     r9d, r8d
    movsxd  rax, r14d
    movzx   ecx, byte [r13 + rax]
.fill:
    cmp     r15d, r12d
    jge     .filled
    test    ecx, ecx
    jz      .filled
    movsxd  rax, r15d
    mov     [r13 + rax], r9b
    cmp     r9d, 1
    jne     .noadd
    inc     ebx
.noadd:
    inc     r15d
    dec     ecx
    jmp     .fill
.filled:
    inc     r14d
    jmp     .loop
.done:
    mov     eax, ebx
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .bss
s481: resb 100002

section .note.GNU-stack noalloc noexec nowrite progbits
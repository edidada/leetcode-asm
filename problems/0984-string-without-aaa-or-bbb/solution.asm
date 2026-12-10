; LeetCode 984. String Without AAA or BBB
; char* strWithout3a3b(int a, int b)
;
; 贪心：每次优先放当前剩余较多的字符，若会形成三个连续相同字符则改放另一个。

extern malloc

section .text
global strWithout3a3b
strWithout3a3b:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     ebx, edi
    mov     ebp, esi
    mov     eax, ebx
    add     eax, ebp
    inc     eax
    movsxd  rdi, eax
    call    malloc wrt ..plt
    mov     r12, rax
    xor     r13d, r13d
    xor     r14d, r14d
    xor     r15d, r15d
.loop:
    mov     eax, ebx
    or      eax, ebp
    jz      .done
    mov     eax, ebx
    cmp     eax, ebp
    jl      .bpref
    test    ebx, ebx
    jz      .putb
    cmp     r14d, 97
    jne     .puta
    cmp     r15d, 97
    jne     .puta
    jmp     .putb
.bpref:
    test    ebp, ebp
    jz      .puta
    cmp     r14d, 98
    jne     .putb
    cmp     r15d, 98
    jne     .putb
    jmp     .puta
.puta:
    mov     r8d, 97
    dec     ebx
    jmp     .st
.putb:
    mov     r8d, 98
    dec     ebp
.st:
    movsxd  rax, r13d
    mov     [r12 + rax], r8b
    inc     r13d
    mov     r15d, r14d
    mov     r14d, r8d
    jmp     .loop
.done:
    movsxd  rax, r13d
    mov     byte [r12 + rax], 0
    mov     rax, r12
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
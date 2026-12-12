; LeetCode 1017. Convert to Base -2
; char* baseNeg2(int n)
;
; 迭代：rem = n & 1，n = -(n - rem) / 2，把 rem 逐个写进缓冲后反转。

extern malloc

section .bss
align 4
buf: resb 64

section .text
global baseNeg2
baseNeg2:
    push    rbx
    push    r12
    sub     rsp, 8

    mov     ebx, edi
    xor     r12d, r12d
    test    ebx, ebx
    jnz     .go
    mov     edi, 2
    call    malloc wrt ..plt
    mov     word [rax], 0x30
    jmp     .out
.go:
.loop:
    test    ebx, ebx
    jz      .done
    mov     eax, ebx
    and     eax, 1
    add     eax, 48
    movsxd  rcx, r12d
    lea     rdx, [rel buf]
    mov     [rdx + rcx], al
    inc     r12d
    mov     ecx, ebx
    and     ecx, 1
    sub     ebx, ecx
    sar     ebx, 1
    neg     ebx
    jmp     .loop
.done:
    movsxd  rdi, r12d
    inc     rdi
    call    malloc wrt ..plt
    mov     rbx, rax
    xor     ecx, ecx
.rev:
    cmp     ecx, r12d
    jge     .revd
    mov     eax, r12d
    dec     eax
    sub     eax, ecx
    movsxd  rax, eax
    lea     rdx, [rel buf]
    mov     r8b, [rdx + rax]
    movsxd  rax, ecx
    mov     [rbx + rax], r8b
    inc     ecx
    jmp     .rev
.revd:
    movsxd  rax, r12d
    mov     byte [rbx + rax], 0
    mov     rax, rbx
.out:
    add     rsp, 8
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
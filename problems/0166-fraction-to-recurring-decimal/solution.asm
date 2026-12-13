; LeetCode 166. Fraction to Recurring Decimal
; char *fractionToDecimal(int numerator, int denominator)
;
; 64 位整数 + 长除法；用 4096 桶的线性探测哈希记录余数首次出现位置，检测循环节。

default rel

section .bss
align 8
ftd166:  resb 4096
keys166: resq 4096
vals166: resd 4096

section .text

global fractionToDecimal
fractionToDecimal:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    movsxd  r12, edi
    movsxd  r13, esi
    lea     r14, [ftd166]
    xor     ebx, ebx
    test    r12, r12
    jnz     .nz
    mov     byte [r14], 48
    mov     byte [r14 + 1], 0
    mov     rax, r14
    jmp     .ret
.nz:
    xor     ebp, ebp
    test    r12, r12
    jns     .p1
    neg     r12
    xor     ebp, 1
.p1:
    test    r13, r13
    jns     .p2
    neg     r13
    xor     ebp, 1
.p2:
    test    ebp, ebp
    jz      .nosign
    mov     byte [r14], 45
    inc     ebx
.nosign:
    mov     rax, r12
    xor     edx, edx
    div     r13
    mov     rbp, rdx
    mov     r10, rax
    test    r10, r10
    jnz     .idig
    mov     byte [r14 + rbx], 48
    inc     ebx
    jmp     .idone
.idig:
    sub     rsp, 32
    xor     ecx, ecx
.d1:
    mov     rax, r10
    xor     edx, edx
    mov     r11d, 10
    div     r11
    add     dl, 48
    mov     [rsp + rcx], dl
    inc     ecx
    mov     r10, rax
    test    r10, r10
    jnz     .d1
.d2:
    dec     ecx
    mov     dl, [rsp + rcx]
    mov     [r14 + rbx], dl
    inc     ebx
    test    ecx, ecx
    jnz     .d2
    add     rsp, 32
.idone:
    test    rbp, rbp
    jz      .end
    mov     byte [r14 + rbx], 46
    inc     ebx
    lea     r8, [keys166]
    xor     ecx, ecx
.hc:
    mov     qword [r8 + rcx*8], 0
    inc     ecx
    cmp     ecx, 4096
    jl      .hc
.frac:
    mov     rax, rbp
    and     eax, 4095
.lk:
    mov     rcx, [r8 + rax*8]
    test    rcx, rcx
    jz      .ins
    cmp     rcx, rbp
    je      .found
    inc     eax
    and     eax, 4095
    jmp     .lk
.ins:
    mov     [r8 + rax*8], rbp
    lea     r9, [vals166]
    mov     [r9 + rax*4], ebx
    imul    rbp, rbp, 10
    mov     rax, rbp
    xor     edx, edx
    div     r13
    mov     rbp, rdx
    add     al, 48
    mov     [r14 + rbx], al
    inc     ebx
    test    rbp, rbp
    jnz     .frac
    jmp     .end
.found:
    lea     r9, [vals166]
    mov     ecx, [r9 + rax*4]
    mov     edx, ebx
.sh:
    cmp     edx, ecx
    jle     .shd
    mov     al, [r14 + rdx - 1]
    mov     [r14 + rdx], al
    dec     edx
    jmp     .sh
.shd:
    mov     byte [r14 + rcx], 40
    inc     ebx
    mov     byte [r14 + rbx], 41
    inc     ebx
.end:
    mov     byte [r14 + rbx], 0
    mov     rax, r14
.ret:
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

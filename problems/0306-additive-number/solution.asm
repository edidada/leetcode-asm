; LeetCode 306. Additive Number
; bool isAdditiveNumber(char *num)
;
; 枚举前两段长度，之后用十进制字符串加法逐个校验后续前缀。

default rel

section .bss
buf306: resb 64

section .text

global isAdditiveNumber
isAdditiveNumber:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 72

    mov     r12, rdi
    xor     eax, eax
.sl:
    cmp     byte [r12 + rax], 0
    je      .sd
    inc     eax
    jmp     .sl
.sd:
    mov     r13d, eax
    mov     r14d, 1
.l1:
    mov     eax, r13d
    sub     eax, 2
    cmp     r14d, eax
    jg      .no
    cmp     byte [r12], '0'
    jne     .l1ok
    cmp     r14d, 1
    jg      .n1
.l1ok:
    mov     r15d, 1
.l2:
    mov     eax, r13d
    sub     eax, r14d
    dec     eax
    cmp     r15d, eax
    jg      .n1
    mov     eax, r14d
    cmp     byte [r12 + rax], '0'
    jne     .l2ok
    cmp     r15d, 1
    jg      .n2
.l2ok:
    mov     dword [rsp + 0], 0
    mov     [rsp + 8], r14d
    mov     eax, r14d
    mov     [rsp + 16], eax
    mov     [rsp + 24], r15d
    lea     eax, [r14 + r15]
    mov     [rsp + 32], eax
    cmp     eax, r13d
    jge     .n2
.chain:
    mov     eax, [rsp + 32]
    cmp     eax, r13d
    jge     .ok
    mov     rdi, r12
    mov     eax, [rsp + 0]
    add     rdi, rax
    mov     esi, [rsp + 8]
    mov     rdx, r12
    mov     eax, [rsp + 16]
    add     rdx, rax
    mov     ecx, [rsp + 24]
    lea     r8, [buf306]
    call    p306_add
    mov     [rsp + 40], eax
    mov     ecx, [rsp + 32]
    add     ecx, eax
    cmp     ecx, r13d
    jg      .n2
    xor     r9d, r9d
.cmp:
    cmp     r9d, [rsp + 40]
    jge     .cmpeq
    mov     ecx, [rsp + 40]
    sub     ecx, 1
    sub     ecx, r9d
    mov     al, [buf306 + rcx]
    mov     ecx, [rsp + 32]
    add     ecx, r9d
    cmp     al, [r12 + rcx]
    jne     .n2
    inc     r9d
    jmp     .cmp
.cmpeq:
    mov     eax, [rsp + 16]
    mov     [rsp + 0], eax
    mov     eax, [rsp + 24]
    mov     [rsp + 8], eax
    mov     eax, [rsp + 32]
    mov     [rsp + 16], eax
    mov     eax, [rsp + 40]
    mov     [rsp + 24], eax
    mov     eax, [rsp + 32]
    add     eax, [rsp + 40]
    mov     [rsp + 32], eax
    cmp     eax, r13d
    jl      .chain
.ok:
    mov     eax, 1
    jmp     .out
.n2:
    inc     r15d
    jmp     .l2
.n1:
    inc     r14d
    jmp     .l1
.no:
    xor     eax, eax
.out:
    add     rsp, 72
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; rdi=a, esi=alen, rdx=b, ecx=blen, r8=out -> eax=length
p306_add:
    mov     r9d, esi
    mov     rsi, rdx
    mov     r10d, ecx
    xor     r11d, r11d
    xor     eax, eax
.l:
    xor     edx, edx
    cmp     eax, r9d
    jge     .nb
    mov     ecx, r9d
    sub     ecx, 1
    sub     ecx, eax
    movzx   edx, byte [rdi + rcx]
    sub     edx, '0'
.nb:
    cmp     eax, r10d
    jge     .nc
    mov     ecx, r10d
    sub     ecx, 1
    sub     ecx, eax
    movzx   ecx, byte [rsi + rcx]
    sub     ecx, '0'
    add     edx, ecx
.nc:
    add     edx, r11d
    xor     r11d, r11d
    cmp     edx, 10
    jl      .ns
    sub     edx, 10
    mov     r11d, 1
.ns:
    add     dl, '0'
    mov     [r8 + rax], dl
    inc     eax
    cmp     eax, r9d
    jl      .l
    cmp     eax, r10d
    jl      .l
    test    r11d, r11d
    jnz     .l
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
; LeetCode 972. Equal Rational Numbers
default rel
section .text
global isRationalEqual

; double parse972(const char *s) -> xmm0
parse972:
    xor eax, eax               ; i
    xorpd xmm0, xmm0           ; ipart
    ; 整数部分
.ip:
    movzx ecx, byte [rdi + rax]
    cmp cl, '0'
    jb .dot
    cmp cl, '9'
    ja .dot
    mulsd xmm0, [rel ten972]
    sub ecx, '0'
    cvtsi2sd xmm1, ecx
    addsd xmm0, xmm1
    inc eax
    jmp .ip
.dot:
    xorpd xmm2, xmm2           ; frac
    xor r8d, r8d               ; p
    cmp cl, '.'
    jne .paren
    inc eax
.fr:
    movzx ecx, byte [rdi + rax]
    cmp cl, '0'
    jb .paren
    cmp cl, '9'
    ja .paren
    mulsd xmm2, [rel ten972]
    sub ecx, '0'
    cvtsi2sd xmm1, ecx
    addsd xmm2, xmm1
    inc r8d
    inc eax
    jmp .fr
.paren:
    ; 10^p
    movsd xmm3, [rel one972]
.pk:
    test r8d, r8d
    jz .pked
    mulsd xmm3, [rel ten972]
    dec r8d
    jmp .pk
.pked:
    divsd xmm2, xmm3           ; frac / 10^p
    addsd xmm0, xmm2
    movzx ecx, byte [rdi + rax]
    cmp cl, '('
    jne .out
    inc eax
    xorpd xmm4, xmm4           ; rep
    xor r9d, r9d               ; r
.rp:
    movzx ecx, byte [rdi + rax]
    cmp cl, '0'
    jb .rped
    cmp cl, '9'
    ja .rped
    mulsd xmm4, [rel ten972]
    sub ecx, '0'
    cvtsi2sd xmm1, ecx
    addsd xmm4, xmm1
    inc r9d
    inc eax
    jmp .rp
.rped:
    ; 10^r
    movsd xmm5, [rel one972]
.rk:
    test r9d, r9d
    jz .rked
    mulsd xmm5, [rel ten972]
    dec r9d
    jmp .rk
.rked:
    subsd xmm5, [rel one972]   ; 10^r - 1
    mulsd xmm5, xmm3           ; 10^p * (10^r - 1)
    divsd xmm4, xmm5
    addsd xmm0, xmm4
.out:
    ret

; bool isRationalEqual(char *s, char *t)
isRationalEqual:
    push rbx
    sub rsp, 16
    mov rbx, rsi
    call parse972
    movsd [rsp], xmm0
    mov rdi, rbx
    call parse972
    movsd xmm1, [rsp]
    subsd xmm1, xmm0
    andpd xmm1, [rel abs972]
    comisd xmm1, [rel eps972]
    setbe al
    movzx eax, al
    add rsp, 16
    pop rbx
    ret

section .rodata
align 8
ten972: dq 0x4024000000000000
one972: dq 0x3FF0000000000000
eps972: dq 0x3E112E0BE826D695
align 16
abs972: dq 0x7FFFFFFFFFFFFFFF, 0x7FFFFFFFFFFFFFFF

section .note.GNU-stack noalloc noexec nowrite progbits

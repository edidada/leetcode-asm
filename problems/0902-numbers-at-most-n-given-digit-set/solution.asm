; 902. Numbers At Most N Given Digit Set
; int atMostNGivenDigitSet(char **digits, int digitsSize, int n)
; 短位数直接求和 m^k；同位数逐位统计小于当前位的数字个数乘以对应幂，全部命中再 +1。
default rel
section .bss
align 32
dg902: resd 16
pw902: resq 16
section .text
global atMostNGivenDigitSet
atMostNGivenDigitSet:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    mov     r14d, edx
    lea     rbx, [rel dg902]
    mov     eax, r14d
    xor     ecx, ecx
.dv:
    xor     edx, edx
    mov     esi, 10
    div     esi
    mov     [rbx + rcx*4], edx
    inc     ecx
    test    eax, eax
    jnz     .dv
    mov     r15d, ecx
    xor     ecx, ecx
    mov     edx, r15d
    dec     edx
.rv:
    cmp     ecx, edx
    jge     .rvd
    mov     eax, [rbx + rcx*4]
    mov     esi, [rbx + rdx*4]
    mov     [rbx + rcx*4], esi
    mov     [rbx + rdx*4], eax
    inc     ecx
    dec     edx
    jmp     .rv
.rvd:
    lea     rbp, [rel pw902]
    mov     qword [rbp], 1
    movsxd  rdi, r13d
    mov     ecx, 1
.pw:
    cmp     ecx, r15d
    jg      .pwd
    mov     rax, [rbp + rcx*8 - 8]
    imul    rax, rdi
    mov     [rbp + rcx*8], rax
    inc     ecx
    jmp     .pw
.pwd:
    xor     r8d, r8d
    mov     ecx, 1
.sum:
    cmp     ecx, r15d
    jge     .sumd
    movsxd  rax, ecx
    add     r8, [rbp + rax*8]
    inc     ecx
    jmp     .sum
.sumd:
    xor     r9d, r9d
.pos:
    cmp     r9d, r15d
    jge     .plus
    mov     eax, r15d
    dec     eax
    sub     eax, r9d
    movsxd  rax, eax
    mov     r10d, [rbx + rax*4]
    xor     r11d, r11d
    xor     ecx, ecx
.cnt:
    cmp     ecx, r13d
    jge     .cntd
    movsxd  rdx, ecx
    mov     rdx, [r12 + rdx*8]
    movzx   esi, byte [rdx]
    sub     esi, 48
    cmp     esi, r10d
    jge     .cntn
    inc     r11d
.cntn:
    inc     ecx
    jmp     .cnt
.cntd:
    movsxd  rdx, r11d
    mov     eax, r15d
    dec     eax
    sub     eax, r9d
    movsxd  rax, eax
    imul    rdx, [rbp + rax*8]
    add     r8, rdx
    xor     ecx, ecx
.in:
    cmp     ecx, r13d
    jge     .ret
    movsxd  rdx, ecx
    mov     rdx, [r12 + rdx*8]
    movzx   esi, byte [rdx]
    sub     esi, 48
    cmp     esi, r10d
    je      .inx
    inc     ecx
    jmp     .in
.inx:
    inc     r9d
    jmp     .pos
.plus:
    inc     r8
.ret:
    mov     eax, r8d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
section .note.GNU-stack noalloc noexec nowrite progbits
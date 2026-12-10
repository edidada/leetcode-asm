; LeetCode 799. Champagne Tower
; double champagneTower(int poured, int query_row, int query_glass)
;
; 逐行模拟：每杯容量 1，多余部分均分给下面两个杯子。

%define MAXR 101

section .bss
align 8
cur: resq MAXR
nxt: resq MAXR

section .text
global champagneTower
champagneTower:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12d, edi          ; poured
    mov     r13d, esi          ; query_row
    mov     r14d, edx          ; query_glass

    lea     rdi, [rel cur]
    xor     eax, eax
    mov     ecx, MAXR*2
.clr:
    mov     qword [rdi], rax
    add     rdi, 8
    dec     ecx
    jnz     .clr

    cvtsi2sd xmm0, r12d
    movsd   [rel cur], xmm0

    xor     ebx, ebx           ; 行号
.row:
    cmp     ebx, r13d
    jge     .answer
    ; 把 cur 分给 nxt
    lea     rdi, [rel nxt]
    xor     eax, eax
    mov     ecx, MAXR
.clr2:
    mov     qword [rdi], rax
    add     rdi, 8
    dec     ecx
    jnz     .clr2

    xor     r15d, r15d
.cup:
    cmp     r15d, ebx
    jg      .row_done
    lea     rax, [rel cur]
    movsxd  rcx, r15d
    movsd   xmm0, [rax + rcx*8]
    movsd   xmm1, [rel one]
    subsd   xmm0, xmm1
    xorpd   xmm2, xmm2
    comisd  xmm0, xmm2
    jbe     .cup_next
    movsd   xmm3, [rel half]
    mulsd   xmm0, xmm3        ; 一半
    lea     rax, [rel nxt]
    movsxd  rcx, r15d
    movsd   xmm4, [rax + rcx*8]
    addsd   xmm4, xmm0
    movsd   [rax + rcx*8], xmm4
    movsd   xmm4, [rax + rcx*8 + 8]
    addsd   xmm4, xmm0
    movsd   [rax + rcx*8 + 8], xmm4
.cup_next:
    inc     r15d
    jmp     .cup
.row_done:
    ; cur = nxt
    lea     rsi, [rel nxt]
    lea     rdi, [rel cur]
    mov     ecx, MAXR
.sw:
    mov     rax, [rsi]
    mov     [rdi], rax
    add     rsi, 8
    add     rdi, 8
    dec     ecx
    jnz     .sw
    inc     ebx
    jmp     .row

.answer:
    lea     rax, [rel cur]
    movsxd  rcx, r14d
    movsd   xmm0, [rax + rcx*8]
    movsd   xmm1, [rel one]
    comisd  xmm0, xmm1
    jbe     .out
    movapd  xmm0, xmm1
.out:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .rodata
align 8
one:    dq 0x3FF0000000000000
half:   dq 0x3FE0000000000000

section .note.GNU-stack noalloc noexec nowrite progbits
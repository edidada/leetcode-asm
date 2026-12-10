; LeetCode 838. Push Dominoes
; char* pushDominoes(char* dominoes)
;
; 从左扫描得到向右的推力强度，从右扫描得到向左的推力强度，比较后决定每格倒向。

%define MAXN 100005

section .bss
align 4
Lf: resd MAXN
Rf: resd MAXN

section .text
global pushDominoes
pushDominoes:
    push    rbx
    push    r12
    push    r13
    push    r14
    sub     rsp, 8

    mov     rbx, rdi
    xor     r13d, r13d
.len:
    cmp     byte [rbx + r13], 0
    je      .len_done
    inc     r13d
    jmp     .len
.len_done:
    mov     r12d, r13d         ; n

    ; 向右
    xor     eax, eax           ; 当前力
    xor     ecx, ecx
.rl:
    cmp     ecx, r12d
    jge     .rdone
    movsxd  rdx, ecx
    movzx   r8d, byte [rbx + rdx]
    cmp     r8d, 'R'
    jne     .r_l
    mov     eax, r12d
    jmp     .rs
.r_l:
    cmp     r8d, 'L'
    jne     .r_d
    xor     eax, eax
    jmp     .rs
.r_d:
    test    eax, eax
    jz      .rs
    dec     eax
.rs:
    movsxd  rdx, ecx
    lea     r9, [rel Rf]
    mov     [r9 + rdx*4], eax
    inc     ecx
    jmp     .rl
.rdone:
    ; 向左
    xor     eax, eax
    lea     ecx, [r12d - 1]
.ll:
    test    ecx, ecx
    js      .ldone
    movsxd  rdx, ecx
    movzx   r8d, byte [rbx + rdx]
    cmp     r8d, 'L'
    jne     .l_r
    mov     eax, r12d
    jmp     .ls
.l_r:
    cmp     r8d, 'R'
    jne     .l_d
    xor     eax, eax
    jmp     .ls
.l_d:
    test    eax, eax
    jz      .ls
    dec     eax
.ls:
    movsxd  rdx, ecx
    lea     r9, [rel Lf]
    mov     [r9 + rdx*4], eax
    dec     ecx
    jmp     .ll
.ldone:
    xor     ecx, ecx
.out:
    cmp     ecx, r12d
    jge     .fin
    movsxd  rdx, ecx
    lea     r9, [rel Lf]
    lea     r10, [rel Rf]
    mov     eax, [r9 + rdx*4]
    mov     r8d, [r10 + rdx*4]
    cmp     eax, r8d
    jle     .goR
    mov     byte [rbx + rdx], 'L'
    jmp     .on
.goR:
    cmp     r8d, eax
    jle     .dot
    mov     byte [rbx + rdx], 'R'
    jmp     .on
.dot:
    mov     byte [rbx + rdx], '.'
.on:
    inc     ecx
    jmp     .out
.fin:
    mov     rax, rbx
    add     rsp, 8
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
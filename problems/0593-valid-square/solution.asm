; LeetCode 593. Valid Square
; bool validSquare(int *p1, int p1Size, int *p2, int p2Size,
;                  int *p3, int p3Size, int *p4, int p4Size)
;
; 六条边平方距离排序后必须满足 d0..d3 相等、d4==d5==2*d0 且 d0>0。

default rel

section .text

global validSquare
validSquare:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 64

    mov     r12, rdi
    mov     r13, rdx
    mov     r14, r8
    mov     r15, [rsp + 112]

    ; {p1p2, p1p3, p1p4, p2p3, p2p4, p3p4}
    mov     rdi, r12
    mov     rsi, r13
    lea     rdx, [rsp + 0]
    call    p593_d
    mov     rdi, r12
    mov     rsi, r14
    lea     rdx, [rsp + 8]
    call    p593_d
    mov     rdi, r12
    mov     rsi, r15
    lea     rdx, [rsp + 16]
    call    p593_d
    mov     rdi, r13
    mov     rsi, r14
    lea     rdx, [rsp + 24]
    call    p593_d
    mov     rdi, r13
    mov     rsi, r15
    lea     rdx, [rsp + 32]
    call    p593_d
    mov     rdi, r14
    mov     rsi, r15
    lea     rdx, [rsp + 40]
    call    p593_d

    ; 插入排序
    mov     ecx, 1
.so:
    cmp     ecx, 6
    jge     .sod
    mov     r8, [rsp + rcx*8]
    mov     edx, ecx
.si:
    test    edx, edx
    jz      .sd2
    mov     rax, [rsp + rdx*8 - 8]
    cmp     rax, r8
    jbe     .sd2
    mov     [rsp + rdx*8], rax
    dec     edx
    jmp     .si
.sd2:
    mov     [rsp + rdx*8], r8
    inc     ecx
    jmp     .so
.sod:
    mov     rax, [rsp + 0]
    test    rax, rax
    jz      .no
    cmp     [rsp + 8], rax
    jne     .no
    cmp     [rsp + 16], rax
    jne     .no
    cmp     [rsp + 24], rax
    jne     .no
    mov     rdx, [rsp + 32]
    cmp     [rsp + 40], rdx
    jne     .no
    add     rax, rax
    cmp     rdx, rax
    jne     .no
    mov     eax, 1
    jmp     .out
.no:
    xor     eax, eax
.out:
    add     rsp, 64
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; rdi=a, rsi=b, rdx=out
p593_d:
    mov     eax, [rdi]
    sub     eax, [rsi]
    movsxd  r8, eax
    imul    r8, r8
    mov     eax, [rdi + 4]
    sub     eax, [rsi + 4]
    movsxd  r9, eax
    imul    r9, r9
    add     r8, r9
    mov     [rdx], r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
; LeetCode 52. N-Queens II
; int totalNQueens(int n)

default rel

%define MAXN 16

section .bss
align 8
q_cols: resd MAXN
q_n:    resd 1
q_cnt:  resd 1

section .text

; q_rec(edi = row)
q_rec:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edi
    cmp     r12d, [rel q_n]
    jne     .place
    inc     dword [rel q_cnt]
    jmp     .done

.place:
    xor     r14d, r14d
.c_loop:
    cmp     r14d, [rel q_n]
    jge     .done
    xor     r15d, r15d
.chk:
    cmp     r15d, r12d
    jge     .ok
    lea     rax, [rel q_cols]
    movsxd  rcx, r15d
    mov     edx, [rax + rcx*4]
    cmp     edx, r14d
    je      .c_next
    mov     r8d, r14d
    sub     r8d, edx
    test    r8d, r8d
    jns     .abs_ok
    neg     r8d
.abs_ok:
    mov     r9d, r12d
    sub     r9d, r15d
    cmp     r8d, r9d
    je      .c_next
    inc     r15d
    jmp     .chk
.ok:
    lea     rax, [rel q_cols]
    movsxd  rcx, r12d
    mov     [rax + rcx*4], r14d
    mov     edi, r12d
    inc     edi
    call    q_rec
.c_next:
    inc     r14d
    jmp     .c_loop

.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

global totalNQueens
totalNQueens:
    push    rbx
    push    r12
    sub     rsp, 8

    mov     [rel q_n], edi
    mov     dword [rel q_cnt], 0
    test    edi, edi
    jz      .fin
    xor     edi, edi
    call    q_rec
.fin:
    mov     eax, [rel q_cnt]

    add     rsp, 8
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

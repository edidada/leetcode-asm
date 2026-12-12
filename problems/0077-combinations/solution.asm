; LeetCode 77. Combinations
; int **combine(int n, int k, int *returnSize, int **returnColumnSizes)

default rel

%define MAXRES 20000
%define MAXDEP 20

section .bss
align 8
co_n:    resd 1
co_k:    resd 1
co_cnt:  resd 1
co_path: resd MAXDEP
co_buf:  resd MAXRES * MAXDEP
co_out:  resq MAXRES
co_cols: resd MAXRES

section .text

; co_rec(edi = start, esi = depth)
co_rec:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edi
    mov     r13d, esi
    cmp     r13d, [rel co_k]
    jne     .rec

    mov     eax, [rel co_cnt]
    imul    edx, eax, MAXDEP
    lea     rbx, [rel co_buf]
    movsxd  rdx, edx
    lea     rbx, [rbx + rdx*4]
    lea     rsi, [rel co_path]
    xor     ecx, ecx
.cp:
    cmp     ecx, r13d
    jge     .cp_done
    movsxd  rax, ecx
    mov     edx, [rsi + rax*4]
    mov     [rbx + rax*4], edx
    inc     ecx
    jmp     .cp
.cp_done:
    mov     eax, [rel co_cnt]
    lea     rdx, [rel co_out]
    movsxd  rcx, eax
    mov     [rdx + rcx*8], rbx
    lea     rdx, [rel co_cols]
    mov     [rdx + rcx*4], r13d
    inc     eax
    mov     [rel co_cnt], eax
    jmp     .done

.rec:
    mov     r14d, r12d
.i_loop:
    cmp     r14d, [rel co_n]
    jg      .done
    lea     rbx, [rel co_path]
    movsxd  rax, r13d
    mov     [rbx + rax*4], r14d
    mov     edi, r14d
    inc     edi
    mov     esi, r13d
    inc     esi
    call    co_rec
    inc     r14d
    jmp     .i_loop

.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

global combine
combine:
    push    rbx
    push    r12
    push    r13
    push    r14
    sub     rsp, 8

    mov     r12d, edi
    mov     r13d, esi
    mov     r14, rdx
    mov     [rsp], rcx
    mov     [rel co_n], r12d
    mov     [rel co_k], r13d
    mov     dword [rel co_cnt], 0

    test    r13d, r13d
    jz      .fin
    mov     edi, 1
    xor     esi, esi
    call    co_rec
.fin:
    mov     eax, [rel co_cnt]
    mov     [r14], eax
    mov     rcx, [rsp]
    lea     rax, [rel co_cols]
    mov     [rcx], rax
    lea     rax, [rel co_out]

    add     rsp, 8
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

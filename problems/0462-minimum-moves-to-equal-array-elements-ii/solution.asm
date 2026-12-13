; LeetCode 462. Minimum Moves to Equal Array Elements II
; int minMoves2(int *nums, int numsSize)

default rel

extern qsort

section .text

cmp462:
    mov     eax, [rdi]
    sub     eax, [rsi]
    ret

global minMoves2
minMoves2:
    push    rbx
    push    r12
    push    r13
    push    r14
    sub     rsp, 8

    mov     r12, rdi
    mov     r13d, esi
    mov     rdi, r12
    movsxd  rsi, r13d
    mov     edx, 4
    lea     rcx, [rel cmp462]
    call    qsort wrt ..plt

    mov     eax, r13d
    sar     eax, 1
    movsxd  rax, eax
    movsxd  r14, dword [r12 + rax*4]

    xor     rbx, rbx
    xor     ecx, ecx
.loop:
    cmp     ecx, r13d
    jge     .done
    movsxd  rax, ecx
    movsxd  rdx, dword [r12 + rax*4]
    mov     rax, rdx
    sub     rax, r14
    jns     .abs_ok
    neg     rax
.abs_ok:
    add     rbx, rax
    inc     ecx
    jmp     .loop
.done:
    mov     rax, rbx
    add     rsp, 8
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret
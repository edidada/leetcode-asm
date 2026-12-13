; LeetCode 532. K-diff Pairs in an Array
; int findPairs(int *nums, int numsSize, int k)

default rel

extern qsort

section .text

cmp532:
    mov     eax, [rdi]
    sub     eax, [rsi]
    ret

global findPairs
findPairs:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12, rdi
    mov     r13d, esi
    mov     r14d, edx
    test    r14d, r14d
    js      .zero

    mov     rdi, r12
    movsxd  rsi, r13d
    mov     edx, 4
    lea     rcx, [rel cmp532]
    call    qsort wrt ..plt

    xor     r15d, r15d               ; count
    xor     ebx, ebx                 ; i
.outer:
    cmp     ebx, r13d
    jge     .done
    lea     ebp, [rbx + 1]           ; j
.inner:
    cmp     ebp, r13d
    jge     .advance
    movsxd  rax, ebp
    movsxd  rdx, ebx
    mov     ecx, [r12 + rax*4]
    sub     ecx, [r12 + rdx*4]
    cmp     ecx, r14d
    jge     .chk
    inc     ebp
    jmp     .inner
.chk:
    jne     .advance
    inc     r15d
.advance:
    inc     ebx
.skip:
    cmp     ebx, r13d
    jge     .outer
    movsxd  rax, ebx
    mov     ecx, [r12 + rax*4]
    lea     eax, [rbx - 1]
    movsxd  rax, eax
    cmp     ecx, [r12 + rax*4]
    jne     .outer
    inc     ebx
    jmp     .skip
.done:
    mov     eax, r15d
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
.zero:
    xor     eax, eax
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
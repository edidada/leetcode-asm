; LeetCode 517. Super Washing Machines
; int findMinMoves(int *machines, int machinesSize)
;
; 贪心：前缀盈亏决定跨界搬运下界，单机盈余决定原地输出下界。

default rel

section .text

global findMinMoves
findMinMoves:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, esi
    xor     eax, eax
    xor     ecx, ecx
.sm:
    cmp     ecx, r12d
    jge     .smd
    add     eax, [rdi + rcx*4]
    inc     ecx
    jmp     .sm
.smd:
    xor     edx, edx
    div     r12d                  ; eax=avg, edx=rem
    test    edx, edx
    jnz     .bad
    mov     r13d, eax             ; avg
    xor     r14d, r14d            ; prefix
    xor     r15d, r15d            ; ans
    xor     ebx, ebx
.l:
    cmp     ebx, r12d
    jge     .done
    mov     eax, [rdi + rbx*4]
    sub     eax, r13d
    add     r14d, eax
    ; 跨界搬运下界 = |prefix|
    mov     eax, r14d
    test    eax, eax
    jns     .pos
    neg     eax
.pos:
    cmp     eax, r15d
    jle     .single
    mov     r15d, eax
.single:
    mov     eax, [rdi + rbx*4]
    sub     eax, r13d
    cmp     eax, r15d
    jle     .next
    mov     r15d, eax
.next:
    inc     ebx
    jmp     .l
.done:
    mov     eax, r15d
    jmp     .out
.bad:
    mov     eax, -1
.out:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
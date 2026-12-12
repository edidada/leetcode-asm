; LeetCode 881. Boats to Save People
; int numRescueBoats(int* people, int peopleSize, int limit)
extern qsort

section .text
cmp_int:
    mov     eax, [rdi]
    mov     edx, [rsi]
    sub     eax, edx
    ret

global numRescueBoats
numRescueBoats:
    push    rbx
    push    r12
    push    r13
    push    r14
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, edx

    mov     rdi, rbx
    movsxd  rsi, r12d
    mov     edx, 4
    lea     rcx, [rel cmp_int]
    call    qsort wrt ..plt

    xor     r14d, r14d         ; 船数
    xor     ecx, ecx           ; lo
    mov     r8d, r12d
    dec     r8d                ; hi
.loop:
    cmp     ecx, r8d
    jg      .done
    inc     r14d
    movsxd  rax, ecx
    mov     r9d, [rbx + rax*4]
    movsxd  rax, r8d
    mov     r10d, [rbx + rax*4]
    add     r9d, r10d
    cmp     r9d, r13d
    jg      .hi_only
    inc     ecx
.hi_only:
    dec     r8d
    jmp     .loop
.done:
    mov     eax, r14d
    add     rsp, 8
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
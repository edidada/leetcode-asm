; LeetCode 2037. Minimum Number of Moves to Seat Everyone
; int minMovesToSeat(int* seats, int seatsSize, int* students, int studentsSize)
;
; 两列数排序后逐位求差的绝对值之和。

section .text
global minMovesToSeat
minMovesToSeat:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi                 ; seats
    mov     r12d, esi                ; seatsSize
    mov     r13, rdx                 ; students
    mov     r14d, ecx                ; studentsSize

    mov     ecx, 1
.s1:
    cmp     ecx, r12d
    jge     .s1d
    movsxd  rax, ecx
    mov     r8d, [rbx + rax*4]
    mov     r9d, ecx
    dec     r9d
.h1:
    test    r9d, r9d
    js      .h1d
    movsxd  rdx, r9d
    mov     eax, [rbx + rdx*4]
    cmp     eax, r8d
    jle     .h1d
    mov     r10d, r9d
    inc     r10d
    movsxd  r10, r10d
    mov     [rbx + r10*4], eax
    dec     r9d
    jmp     .h1
.h1d:
    mov     r10d, r9d
    inc     r10d
    movsxd  r10, r10d
    mov     [rbx + r10*4], r8d
    inc     ecx
    jmp     .s1
.s1d:
    mov     ecx, 1
.s2:
    cmp     ecx, r14d
    jge     .s2d
    movsxd  rax, ecx
    mov     r8d, [r13 + rax*4]
    mov     r9d, ecx
    dec     r9d
.h2:
    test    r9d, r9d
    js      .h2d
    movsxd  rdx, r9d
    mov     eax, [r13 + rdx*4]
    cmp     eax, r8d
    jle     .h2d
    mov     r10d, r9d
    inc     r10d
    movsxd  r10, r10d
    mov     [r13 + r10*4], eax
    dec     r9d
    jmp     .h2
.h2d:
    mov     r10d, r9d
    inc     r10d
    movsxd  r10, r10d
    mov     [r13 + r10*4], r8d
    inc     ecx
    jmp     .s2
.s2d:
    xor     r15d, r15d
    xor     ecx, ecx
.sum:
    cmp     ecx, r12d
    jge     .sumd
    movsxd  rax, ecx
    mov     eax, [rbx + rax*4]
    movsxd  rdx, ecx
    sub     eax, [r13 + rdx*4]
    mov     edx, eax
    sar     edx, 31
    xor     eax, edx
    sub     eax, edx
    add     r15d, eax
    inc     ecx
    jmp     .sum
.sumd:
    mov     eax, r15d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

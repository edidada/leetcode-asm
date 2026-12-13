; LeetCode 475. Heaters
; int findRadius(int *houses, int housesSize, int *heaters, int heatersSize)

default rel

extern qsort

section .text

cmp475:
    mov     eax, [rdi]
    sub     eax, [rsi]
    ret

global findRadius
findRadius:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12, rdi
    mov     r13d, esi
    mov     r14, rdx
    mov     r15d, ecx

    mov     rdi, r14
    movsxd  rsi, r15d
    mov     edx, 4
    lea     rcx, [rel cmp475]
    call    qsort wrt ..plt

    xor     ebp, ebp             ; best
    xor     ebx, ebx             ; i
.h:
    cmp     ebx, r13d
    jge     .done
    movsxd  r8, dword [r12 + rbx*4]   ; house
    xor     ecx, ecx             ; lo
    mov     edx, r15d            ; hi
.bs:
    cmp     ecx, edx
    jge     .bsd
    mov     eax, ecx
    add     eax, edx
    shr     eax, 1
    movsxd  rax, eax
    movsxd  r9, dword [r14 + rax*4]
    cmp     r9, r8
    jge     .go_left
    lea     ecx, [rax + 1]
    jmp     .bs
.go_left:
    mov     edx, eax
    jmp     .bs
.bsd:
    mov     r10, 0x7fffffffffffffff
    cmp     ecx, r15d
    jge     .left
    movsxd  rax, ecx
    movsxd  r9, dword [r14 + rax*4]
    sub     r9, r8
    cmp     r9, r10
    jge     .left
    mov     r10, r9
.left:
    test    ecx, ecx
    jz      .cmp
    movsxd  rax, ecx
    movsxd  r9, dword [r14 + rax*4 - 4]
    mov     rax, r8
    sub     rax, r9
    cmp     rax, r10
    jge     .cmp
    mov     r10, rax
.cmp:
    cmp     r10d, ebp
    jle     .hn
    mov     ebp, r10d
.hn:
    inc     ebx
    jmp     .h
.done:
    mov     eax, ebp
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
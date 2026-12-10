; LeetCode 1040. Moving Stones Until Consecutive II
; int* numMovesStonesII(int* stones, int stonesSize, int* returnSize)
;
; 排序后：
;   max = max(a[n-1]-a[1], a[n-2]-a[0]) - (n-2)
;   min = n - (窗口内最多石子数)，窗口指跨度 < n 的连续区间；
;         若窗口里有 n-1 颗且它们已经连续，则需要 2 步（不能一步挪进去）。

extern malloc

section .bss
align 4
ms2_st: resd 1024

section .text
global numMovesStonesII
numMovesStonesII:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    mov     r12d, esi
    mov     [rsp + 0], rdx
    lea     r10, [rel ms2_st]
    xor     ecx, ecx
.cp:
    cmp     ecx, r12d
    jge     .cpd
    movsxd  rax, ecx
    mov     edx, [rdi + rax*4]
    mov     [r10 + rax*4], edx
    inc     ecx
    jmp     .cp
.cpd:
    mov     r8d, 1
.s:
    cmp     r8d, r12d
    jge     .sd
    movsxd  rax, r8d
    mov     r9d, [r10 + rax*4]
    mov     ecx, r8d
    dec     ecx
.si:
    test    ecx, ecx
    js      .sip
    movsxd  rax, ecx
    mov     edx, [r10 + rax*4]
    cmp     edx, r9d
    jle     .sip
    mov     [r10 + rax*4 + 4], edx
    dec     ecx
    jmp     .si
.sip:
    inc     ecx
    movsxd  rcx, ecx
    mov     [r10 + rcx*4], r9d
    inc     r8d
    jmp     .s
.sd:
    mov     r11d, r12d
    sub     r11d, 2
    mov     eax, r12d
    dec     eax
    movsxd  rax, eax
    mov     edx, [r10 + rax*4]
    mov     ebp, [r10 + 4]
    sub     edx, ebp
    mov     eax, r12d
    sub     eax, 2
    movsxd  rax, eax
    mov     r8d, [r10 + rax*4]
    mov     r9d, [r10]
    sub     r8d, r9d
    cmp     r8d, edx
    jle     .mx2
    mov     edx, r8d
.mx2:
    sub     edx, r11d
    mov     [rsp + 8], edx

    mov     r15d, 2000000000
    xor     r13d, r13d
    xor     r14d, r14d
.mi:
    cmp     r13d, r12d
    jge     .mid
.mj:
    mov     eax, r14d
    inc     eax
    cmp     eax, r12d
    jge     .mjd
    movsxd  rcx, r14d
    mov     edx, [r10 + rcx*4 + 4]
    movsxd  rcx, r13d
    mov     r8d, [r10 + rcx*4]
    sub     edx, r8d
    cmp     edx, r12d
    jge     .mjd
    inc     r14d
    jmp     .mj
.mjd:
    mov     eax, r14d
    sub     eax, r13d
    inc     eax
    mov     r8d, r12d
    sub     r8d, eax
    js      .mn
    cmp     eax, r12d
    jne     .mn
    xor     r8d, r8d
    jmp     .mn
.mn:
    cmp     r8d, r15d
    jge     .mn2
    mov     r15d, r8d
.mn2:
    inc     r13d
    jmp     .mi
.mid:
    mov     edi, 8
    call    malloc wrt ..plt
    mov     [rax], r15d
    mov     edx, [rsp + 8]
    mov     [rax + 4], edx
    mov     rcx, [rsp + 0]
    mov     dword [rcx], 2
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
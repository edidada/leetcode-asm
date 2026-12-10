; LeetCode 986. Interval List Intersections
; int** intervalIntersection(int** firstList, int firstListSize, int* firstListColSize,
;     int** secondList, int secondListSize, int* secondListColSize,
;     int* returnSize, int** returnColumnSizes)
;
; 双指针：两区间交集为 [max(左), min(右)]，右端点较小者前进。

extern malloc

section .text
global intervalIntersection
intervalIntersection:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 56

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13, rcx
    mov     r14d, r8d
    mov     r15d, r12d
    add     r15d, r14d
    test    r15d, r15d
    jnz     .szok
    mov     r15d, 1
.szok:
    movsxd  rdi, r15d
    shl     rdi, 3
    call    malloc wrt ..plt
    mov     [rsp + 8], rax
    movsxd  rdi, r15d
    shl     rdi, 2
    call    malloc wrt ..plt
    mov     [rsp + 16], rax
    mov     dword [rsp + 24], 0
    mov     dword [rsp + 28], 0
    mov     dword [rsp + 32], 0
.loop:
    mov     eax, [rsp + 28]
    cmp     eax, r12d
    jge     .done
    mov     eax, [rsp + 32]
    cmp     eax, r14d
    jge     .done
    movsxd  rax, dword [rsp + 28]
    mov     rsi, [rbx + rax*8]
    movsxd  rdx, dword [rsp + 32]
    mov     rdi, [r13 + rdx*8]
    mov     r8d, [rsi]
    mov     r9d, [rsi + 4]
    mov     r10d, [rdi]
    mov     r11d, [rdi + 4]
    mov     eax, r8d
    cmp     r10d, eax
    jle     .m1
    mov     eax, r10d
.m1:
    mov     ecx, r9d
    cmp     r11d, ecx
    jge     .m2
    mov     ecx, r11d
.m2:
    cmp     eax, ecx
    jg      .adv
    mov     [rsp + 40], eax
    mov     [rsp + 44], ecx
    mov     edi, 8
    call    malloc wrt ..plt
    mov     edx, [rsp + 40]
    mov     [rax], edx
    mov     edx, [rsp + 44]
    mov     [rax + 4], edx
    mov     ecx, [rsp + 24]
    movsxd  rcx, ecx
    mov     rdx, [rsp + 8]
    mov     [rdx + rcx*8], rax
    mov     rdx, [rsp + 16]
    mov     dword [rdx + rcx*4], 2
    inc     ecx
    mov     [rsp + 24], ecx
    movsxd  rax, dword [rsp + 28]
    mov     rsi, [rbx + rax*8]
    movsxd  rax, dword [rsp + 32]
    mov     rdi, [r13 + rax*8]
    mov     r9d, [rsi + 4]
    mov     r11d, [rdi + 4]
.adv:
    cmp     r9d, r11d
    jge     .adv2
    inc     dword [rsp + 28]
    jmp     .loop
.adv2:
    inc     dword [rsp + 32]
    jmp     .loop
.done:
    mov     rax, [rsp + 112]
    mov     ecx, [rsp + 24]
    mov     [rax], ecx
    mov     rax, [rsp + 120]
    mov     rdx, [rsp + 16]
    mov     [rax], rdx
    mov     rax, [rsp + 8]
    add     rsp, 56
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
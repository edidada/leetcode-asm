; LeetCode 1562. Find Latest Group of Size M
; int findLatestStep(int* arr, int arrSize, int m)
;
; 端点长度法：len[] 只在区间端点处有效，cnt[] 记录每种长度的区间个数。

section .bss
len62: resd 100010
cnt62: resd 100010
on62:  resb 100010

section .text
global findLatestStep
findLatestStep:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 32

    mov     rbx, rdi
    mov     r12d, esi                ; n
    mov     r13d, edx                ; m
    lea     r8, [rel on62]
    lea     r9, [rel len62]
    lea     r14, [rel cnt62]
    mov     [rsp], r8
    mov     [rsp+8], r9

    xor     ecx, ecx
    mov     eax, r12d
    inc     eax
.z:
    cmp     ecx, eax
    jge     .zd
    movsxd  rdx, ecx
    mov     dword [r14 + rdx*4], 0
    mov     byte [r8 + rdx], 0
    inc     ecx
    jmp     .z
.zd:
    mov     dword [rsp+16], -1       ; 答案
    xor     r15d, r15d               ; 序号
.step:
    cmp     r15d, r12d
    jge     .done
    movsxd  rax, r15d
    mov     edi, [rbx + rax*4]       ; p
    mov     r8, [rsp]
    mov     r9, [rsp+8]
    movsxd  rax, edi
    mov     byte [r8 + rax], 1
    xor     r10d, r10d               ; la
    xor     r11d, r11d               ; ra
    mov     edx, edi
    dec     edx
    test    edx, edx
    jle     .noleft
    movsxd  rcx, edx
    cmp     byte [r8 + rcx], 0
    je      .noleft
    mov     r10d, [r9 + rcx*4]
.noleft:
    mov     edx, edi
    inc     edx
    cmp     edx, r12d
    jg      .noright
    movsxd  rcx, edx
    cmp     byte [r8 + rcx], 0
    je      .noright
    mov     r11d, [r9 + rcx*4]
.noright:
    ; total = la + ra + 1
    mov     esi, r10d
    add     esi, r11d
    inc     esi
    test    r10d, r10d
    jz      .nl2
    movsxd  rcx, r10d
    dec     dword [r14 + rcx*4]
.nl2:
    test    r11d, r11d
    jz      .nr2
    movsxd  rcx, r11d
    dec     dword [r14 + rcx*4]
.nr2:
    movsxd  rcx, esi
    inc     dword [r14 + rcx*4]
    ; len[p-la] = total
    mov     ecx, edi
    sub     ecx, r10d
    movsxd  rcx, ecx
    mov     [r9 + rcx*4], esi
    ; len[p+ra] = total
    mov     ecx, edi
    add     ecx, r11d
    movsxd  rcx, ecx
    mov     [r9 + rcx*4], esi
    movsxd  rcx, edi
    mov     [r9 + rcx*4], esi
    ; 检查 cnt[m]
    movsxd  rcx, r13d
    cmp     dword [r14 + rcx*4], 0
    jle     .nx
    mov     eax, r15d
    inc     eax
    mov     [rsp+16], eax
.nx:
    inc     r15d
    jmp     .step
.done:
    mov     eax, [rsp+16]
    add     rsp, 32
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

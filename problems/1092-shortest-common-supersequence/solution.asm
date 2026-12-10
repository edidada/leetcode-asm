; LeetCode 1092. Shortest Common Supersequence
; char* shortestCommonSupersequence(char* str1, char* str2)
;
; 先求后缀 LCS 表 dp[i][j] = LCS(s1[i:], s2[j:])，从后往前填；
; 再从头重建：字符相同则同时输出、同时前进；否则比较 dp[i+1][j] 与 dp[i][j+1]，
; 走 LCS 更大的那边，把落单字符先输出；最后补齐剩余部分。

extern malloc

section .bss
align 4
sc_dp:  resd 1006004
sc_buf: resb 4096

section .text
global shortestCommonSupersequence
shortestCommonSupersequence:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 9

    mov     rbx, rdi
    mov     r12, rsi
    xor     ecx, ecx
.l1:
    cmp     byte [rbx + rcx], 0
    je      .l1d
    inc     ecx
    jmp     .l1
.l1d:
    mov     r13d, ecx
    xor     ecx, ecx
.l2:
    cmp     byte [r12 + rcx], 0
    je      .l2d
    inc     ecx
    jmp     .l2
.l2d:
    mov     r14d, ecx

    mov     ebp, r14d
    inc     ebp

    lea     r15, [rel sc_dp]
    movsxd  rcx, r14d
    xor     eax, eax
.c0:
    cmp     rcx, 0
    jl      .c0d
    mov     eax, r13d
    imul    eax, ebp
    add     eax, ecx
    movsxd  rax, eax
    mov     dword [r15 + rax*4], 0
    dec     rcx
    jmp     .c0
.c0d:
    xor     ecx, ecx
.r0:
    cmp     ecx, r13d
    jg      .r0d
    mov     eax, ecx
    imul    eax, ebp
    add     eax, r14d
    movsxd  rax, eax
    mov     dword [r15 + rax*4], 0
    inc     ecx
    jmp     .r0
.r0d:
    mov     r8d, r13d
    dec     r8d
.i:
    test    r8d, r8d
    js      .id
    mov     r9d, r14d
    dec     r9d
.j:
    test    r9d, r9d
    js      .jd
    movsxd  rax, r8d
    movzx   ecx, byte [rbx + rax]
    movsxd  rax, r9d
    movzx   eax, byte [r12 + rax]
    cmp     ecx, eax
    jne     .ne
    lea     eax, [r8d + 1]
    imul    eax, ebp
    add     eax, r9d
    inc     eax
    movsxd  rax, eax
    mov     edx, [r15 + rax*4]
    inc     edx
    jmp     .st
.ne:
    lea     eax, [r8d + 1]
    imul    eax, ebp
    add     eax, r9d
    movsxd  rax, eax
    mov     edx, [r15 + rax*4]
    mov     eax, r8d
    imul    eax, ebp
    add     eax, r9d
    inc     eax
    movsxd  rax, eax
    mov     eax, [r15 + rax*4]
    cmp     eax, edx
    jle     .st
    mov     edx, eax
.st:
    mov     eax, r8d
    imul    eax, ebp
    add     eax, r9d
    movsxd  rax, eax
    mov     [r15 + rax*4], edx
    dec     r9d
    jmp     .j
.jd:
    dec     r8d
    jmp     .i
.id:
    xor     r8d, r8d
    xor     r9d, r9d
    xor     r10d, r10d
    lea     r11, [rel sc_buf]
.rec:
    cmp     r8d, r13d
    jge     .tail2
    cmp     r9d, r14d
    jge     .tail1
    movsxd  rax, r8d
    movzx   ecx, byte [rbx + rax]
    movsxd  rax, r9d
    movzx   eax, byte [r12 + rax]
    cmp     ecx, eax
    jne     .nq
    movsxd  rax, r10d
    mov     [r11 + rax], cl
    inc     r10d
    inc     r8d
    inc     r9d
    jmp     .rec
.nq:
    lea     eax, [r8d + 1]
    imul    eax, ebp
    add     eax, r9d
    movsxd  rax, eax
    mov     edx, [r15 + rax*4]
    mov     eax, r8d
    imul    eax, ebp
    add     eax, r9d
    inc     eax
    movsxd  rax, eax
    mov     eax, [r15 + rax*4]
    cmp     edx, eax
    jl      .take2
    movsxd  rax, r8d
    movzx   ecx, byte [rbx + rax]
    movsxd  rax, r10d
    mov     [r11 + rax], cl
    inc     r10d
    inc     r8d
    jmp     .rec
.take2:
    movsxd  rax, r9d
    movzx   ecx, byte [r12 + rax]
    movsxd  rax, r10d
    mov     [r11 + rax], cl
    inc     r10d
    inc     r9d
    jmp     .rec
.tail1:
    cmp     r8d, r13d
    jge     .emit
    movsxd  rax, r8d
    movzx   ecx, byte [rbx + rax]
    movsxd  rax, r10d
    mov     [r11 + rax], cl
    inc     r10d
    inc     r8d
    jmp     .tail1
.tail2:
    cmp     r9d, r14d
    jge     .emit
    movsxd  rax, r9d
    movzx   ecx, byte [r12 + rax]
    movsxd  rax, r10d
    mov     [r11 + rax], cl
    inc     r10d
    inc     r9d
    jmp     .tail2
.emit:
    mov     [rsp + 0], r10d
    movsxd  rdi, r10d
    inc     rdi
    call    malloc wrt ..plt
    mov     r10d, [rsp + 0]
    mov     rbx, rax
    xor     ecx, ecx
    lea     rsi, [rel sc_buf]
.cp:
    cmp     ecx, r10d
    jge     .cpd
    movsxd  rax, ecx
    mov     dl, [rsi + rax]
    mov     [rbx + rax], dl
    inc     ecx
    jmp     .cp
.cpd:
    movsxd  rax, r10d
    mov     byte [rbx + rax], 0
    mov     rax, rbx
    add     rsp, 9
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
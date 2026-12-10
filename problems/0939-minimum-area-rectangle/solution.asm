; LeetCode 939. Minimum Area Rectangle
; int minAreaRect(int** points, int pointsSize, int* pointsColSize)
;
; 枚举对角点对，再线性检查另外两个角是否在点集中，取最小面积。

section .text
global minAreaRect
minAreaRect:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi           ; points
    mov     r12d, esi          ; n
    mov     r13d, 0x7fffffff   ; 最优面积

    xor     r14d, r14d         ; i
.oi:
    mov     eax, r12d
    dec     eax
    cmp     r14d, eax
    jge     .oid
    movsxd  rax, r14d
    mov     rsi, [rbx + rax*8]
    mov     r8d, [rsi]         ; xi
    mov     r9d, [rsi + 4]     ; yi
    mov     ebp, r14d
    inc     ebp                ; j
.oj:
    cmp     ebp, r12d
    jge     .ojd
    movsxd  rax, ebp
    mov     rsi, [rbx + rax*8]
    mov     r10d, [rsi]        ; xj
    mov     r11d, [rsi + 4]    ; yj
    cmp     r10d, r8d
    je      .ojn
    cmp     r11d, r9d
    je      .ojn
    ; 检查 (xi,yj) 与 (xj,yi)
    xor     ecx, ecx           ; k
    xor     edx, edx           ; f1
    xor     edi, edi           ; f2
.find:
    cmp     ecx, r12d
    jge     .findd
    movsxd  rax, ecx
    mov     rsi, [rbx + rax*8]
    cmp     dword [rsi], r8d
    jne     .k1
    cmp     dword [rsi + 4], r11d
    jne     .k1
    mov     edx, 1
    jmp     .knext
.k1:
    cmp     dword [rsi], r10d
    jne     .knext
    cmp     dword [rsi + 4], r9d
    jne     .knext
    mov     edi, 1
.knext:
    inc     ecx
    test    edx, edx
    jz      .find
    test    edi, edi
    jz      .find
.findd:
    test    edx, edx
    jz      .ojn
    test    edi, edi
    jz      .ojn
    ; 面积 = |xi-xj| * |yi-yj|
    mov     eax, r8d
    sub     eax, r10d
    mov     ecx, eax
    neg     ecx
    cmp     ecx, eax
    jge     .a1
    mov     eax, ecx
.a1:
    mov     edx, r9d
    sub     edx, r11d
    mov     ecx, edx
    neg     ecx
    cmp     ecx, edx
    jge     .a2
    mov     edx, ecx
.a2:
    imul    eax, edx
    cmp     eax, r13d
    jge     .ojn
    mov     r13d, eax
.ojn:
    inc     ebp
    jmp     .oj
.ojd:
    inc     r14d
    jmp     .oi
.oid:
    cmp     r13d, 0x7fffffff
    jne     .ret
    xor     r13d, r13d
.ret:
    mov     eax, r13d
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
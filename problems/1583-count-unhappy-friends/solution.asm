; LeetCode 1583. Count Unhappy Friends
; int unhappyFriends(int n, int** preferences, int preferencesSize, int* preferencesColSize,
;                    int** pairs, int pairsSize, int* pairsColSize)

section .bss
rk83: resd 260100
pt83: resd 510

section .text
global unhappyFriends
unhappyFriends:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 48
    mov     rbp, rsp

    mov     r12d, edi                ; n
    mov     r13, rsi                 ; preferences
    mov     r14, r8                  ; pairs
    mov     r15d, r9d                ; pairsSize
    ; rank[x*n+u] = 位置
    xor     ecx, ecx
.rx:
    cmp     ecx, r12d
    jge     .rxd
    movsxd  rax, ecx
    mov     rdx, [r13 + rax*8]
    mov     eax, ecx
    imul    eax, r12d
    mov     [rbp], eax               ; base = x*n
    xor     r8d, r8d
.ry:
    mov     eax, r12d
    dec     eax
    cmp     r8d, eax
    jge     .ryd
    movsxd  rax, r8d
    mov     edx, [rdx + rax*4]       ; u
    ; 写 rk[base + u]
    mov     eax, [rbp]
    add     eax, edx
    cdqe
    lea     r9, [rel rk83]
    mov     [r9 + rax*4], r8d
    movsxd  rax, ecx
    mov     rdx, [r13 + rax*8]
    inc     r8d
    jmp     .ry
.ryd:
    inc     ecx
    jmp     .rx
.rxd:
    ; partner
    lea     r9, [rel pt83]
    xor     ecx, ecx
.p:
    cmp     ecx, r15d
    jge     .pd
    movsxd  rax, ecx
    mov     rdx, [r14 + rax*8]
    mov     r8d, [rdx]
    mov     r10d, [rdx+4]
    movsxd  r8, r8d
    mov     [r9 + r8*4], r10d
    movsxd  r10, r10d
    mov     [r9 + r10*4], r8d
    inc     ecx
    jmp     .p
.pd:
    ; 统计
    xor     r11d, r11d               ; 答案
    xor     ecx, ecx                 ; x
.cx:
    cmp     ecx, r12d
    jge     .cxd
    lea     r9, [rel pt83]
    movsxd  rax, ecx
    mov     r8d, [r9 + rax*4]        ; y = partner[x]
    mov     rdx, [r13 + rax*8]       ; 偏好表
    xor     r10d, r10d               ; k
.ck:
    mov     eax, r12d
    dec     eax
    cmp     r10d, eax
    jge     .cxn
    movsxd  rax, r10d
    mov     eax, [rdx + rax*4]       ; u
    cmp     eax, r8d
    je      .cxn
    ; pu = partner[u]
    movsxd  rdi, eax
    mov     esi, [r9 + rdi*4]
    ; 比较 rk[u*n+x] 与 rk[u*n+pu]
    mov     edi, eax
    imul    edi, r12d
    mov     eax, edi
    add     eax, ecx
    cdqe
    lea     rbx, [rel rk83]
    mov     edi, [rbx + rax*4]
    mov     eax, [rbp+8]
    mov     eax, edi
    ; 第二项
    mov     edi, [rbp+8]
    mov     eax, r10d
    movsxd  rax, r10d
    mov     eax, [rdx + rax*4]
    imul    eax, r12d
    add     eax, esi
    cdqe
    mov     eax, [rbx + rax*4]
    ; 重新取第一项
    movsxd  rdi, r10d
    mov     edi, [rdx + rdi*4]
    imul    edi, r12d
    add     edi, ecx
    movsxd  rdi, edi
    mov     edi, [rbx + rdi*4]
    cmp     edi, eax
    jge     .ckn
    inc     r11d
    jmp     .cxn
.ckn:
    inc     r10d
    jmp     .ck
.cxn:
    inc     ecx
    jmp     .cx
.cxd:
    mov     eax, r11d
    add     rsp, 48
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

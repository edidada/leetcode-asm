; LeetCode 1690. Stone Game VII
; int stoneGameVII(int* stones, int stonesSize)
;
; 区间 DP：dp[i][j] = max(剩余和(dp[i+1][j] 情形), 剩余和(dp[i][j-1] 情形))
; dp[i][j] = max(pre[j+1]-pre[i+1] - dp[i+1][j], pre[j]-pre[i] - dp[i][j-1])

section .bss
pre90: resd 1001
dp90:  resd 1000000

section .text
global stoneGameVII
stoneGameVII:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    push    rbp

    mov     r13d, esi                ; n
    lea     r12, [rel pre90]
    mov     dword [r12], 0
    xor     ecx, ecx
.p:
    cmp     ecx, r13d
    jge     .pd
    movsxd  rax, ecx
    mov     edx, [rdi + rax*4]
    add     edx, [r12 + rax*4]
    lea     r8, [rax + 1]
    mov     [r12 + r8*4], edx
    inc     ecx
    jmp     .p
.pd:
    lea     rbx, [rel dp90]
    ; 对角线清零（跨用例复用同一块静态区，必须复位）
    xor     ecx, ecx
.z:
    cmp     ecx, r13d
    jge     .zd
    mov     eax, ecx
    imul    eax, r13d
    add     eax, ecx
    movsxd  rax, eax
    mov     dword [rbx + rax*4], 0
    inc     ecx
    jmp     .z
.zd:
    mov     r14d, 2                  ; len
.L:
    cmp     r14d, r13d
    jg      .Ld
    xor     r15d, r15d               ; i
    mov     ebp, r13d
    sub     ebp, r14d
.I:
    cmp     r15d, ebp
    jg      .Id
    mov     r8d, r15d
    add     r8d, r14d
    dec     r8d                      ; j
    mov     eax, r15d
    imul    eax, r13d                ; i*n
    ; s1 = pre[j+1] - pre[i+1]
    lea     ecx, [r8d + 1]
    movsxd  rcx, ecx
    mov     edx, [r12 + rcx*4]
    lea     ecx, [r15d + 1]
    movsxd  rcx, ecx
    sub     edx, [r12 + rcx*4]
    ; a = s1 - dp[i+1][j]
    lea     ecx, [r15d + 1]
    imul    ecx, r13d
    add     ecx, r8d
    movsxd  rcx, ecx
    sub     edx, [rbx + rcx*4]
    ; s2 = pre[j] - pre[i]
    movsxd  r9, r8d
    mov     r10d, [r12 + r9*4]
    movsxd  r9, r15d
    sub     r10d, [r12 + r9*4]
    ; b = s2 - dp[i][j-1]
    mov     ecx, eax
    add     ecx, r8d
    dec     ecx
    movsxd  rcx, ecx
    sub     r10d, [rbx + rcx*4]
    cmp     edx, r10d
    jge     .st
    mov     edx, r10d
.st:
    mov     ecx, eax
    add     ecx, r8d
    movsxd  rcx, ecx
    mov     [rbx + rcx*4], edx
    inc     r15d
    jmp     .I
.Id:
    inc     r14d
    jmp     .L
.Ld:
    mov     eax, r13d
    dec     eax
    movsxd  rax, eax
    mov     eax, [rbx + rax*4]

    pop     rbp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

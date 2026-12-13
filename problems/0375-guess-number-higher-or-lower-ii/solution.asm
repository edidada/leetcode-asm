; LeetCode 375. Guess Number Higher or Lower II
; int getMoneyAmount(int n)
; 区间 DP：dp[i][j] = min_k (k + max(dp[i][k-1], dp[k+1][j]))
;
; System V AMD64 ABI: edi = n, 返回值 eax

default rel

section .text
global getMoneyAmount
getMoneyAmount:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12d, edi
    cmp     r12d, 1
    jle     .zero
    mov     r13d, 2
.len:
    cmp     r13d, r12d
    jg      .done
    mov     r14d, 1
.i:
    mov     eax, r12d
    sub     eax, r13d
    inc     eax
    cmp     r14d, eax
    jg      .nextlen
    mov     r15d, r14d
    add     r15d, r13d
    dec     r15d
    mov     r9d, 0x7fffffff
    mov     ebx, r14d
.k:
    cmp     ebx, r15d
    jg      .kdone
    xor     r8d, r8d
    cmp     ebx, r14d
    jle     .noL
    mov     eax, r14d
    imul    eax, 201
    add     eax, ebx
    dec     eax
    lea     r10, [rel dp375]
    mov     r8d, [r10 + rax*4]
.noL:
    cmp     ebx, r15d
    jge     .noR
    mov     eax, ebx
    inc     eax
    imul    eax, 201
    add     eax, r15d
    lea     r10, [rel dp375]
    mov     edx, [r10 + rax*4]
    cmp     edx, r8d
    jle     .noR
    mov     r8d, edx
.noR:
    add     r8d, ebx
    cmp     r8d, r9d
    jge     .knext
    mov     r9d, r8d
.knext:
    inc     ebx
    jmp     .k
.kdone:
    mov     eax, r14d
    imul    eax, 201
    add     eax, r15d
    lea     r10, [rel dp375]
    mov     [r10 + rax*4], r9d
    inc     r14d
    jmp     .i
.nextlen:
    inc     r13d
    jmp     .len
.done:
    lea     r10, [rel dp375]
    mov     eax, 201
    add     eax, r12d
    mov     eax, [r10 + rax*4]
    jmp     .ret
.zero:
    xor     eax, eax
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .bss
dp375: resd 201*201

section .note.GNU-stack noalloc noexec nowrite progbits
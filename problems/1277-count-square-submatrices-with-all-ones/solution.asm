; LeetCode 1277. Count Square Submatrices with All Ones
; int countSquares(int** matrix, int matrixSize, int* matrixColSize)
;
; dp[i][j] = 以 (i,j) 为右下角的最大全 1 正方形边长
;          = 1 + min(dp[i-1][j], dp[i][j-1], dp[i-1][j-1])（matrix[i][j]=1）

section .bss
align 16
dp77: resd 90000

section .text
global countSquares
countSquares:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    mov     r15, rdi                  ; matrix
    mov     r14d, esi                 ; rows
    mov     r13d, [rdx]               ; cols
    xor     r12d, r12d                ; 答案
    xor     ebx, ebx                  ; i
.ri:
    cmp     ebx, r14d
    jge     .done
    mov     rbp, [r15 + rbx*8]
    mov     r11d, ebx
    imul    r11d, r13d
    xor     r10d, r10d
.cj:
    cmp     r10d, r13d
    jge     .rin
    mov     eax, [rbp + r10*4]
    test    eax, eax
    jz      .zero
    xor     ecx, ecx
    test    ebx, ebx
    jz      .setone
    test    r10d, r10d
    jz      .setone
    mov     r8d, r11d
    add     r8d, r10d
    movsxd  rdx, r8d
    lea     r9, [rel dp77]
    mov     ecx, [r9 + rdx*4 - 4]
    mov     eax, r8d
    sub     eax, r13d
    movsxd  rax, eax
    mov     esi, [r9 + rax*4]
    cmp     esi, ecx
    cmovl   ecx, esi
    dec     eax
    movsxd  rax, eax
    mov     esi, [r9 + rax*4]
    cmp     esi, ecx
    cmovl   ecx, esi
    inc     ecx
    mov     [r9 + rdx*4], ecx
    add     r12d, ecx
    inc     r10d
    jmp     .cj
.zero:
    xor     ecx, ecx
.setone:
    mov     r8d, r11d
    add     r8d, r10d
    movsxd  rdx, r8d
    lea     r9, [rel dp77]
    test    eax, eax
    jnz     .store1
    xor     ecx, ecx
    jmp     .store
.store1:
    mov     ecx, 1
.store:
    mov     [r9 + rdx*4], ecx
    add     r12d, ecx
    inc     r10d
    jmp     .cj
.rin:
    inc     ebx
    jmp     .ri
.done:
    mov     eax, r12d
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
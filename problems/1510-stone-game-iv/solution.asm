; LeetCode 1510. Stone Game IV
; bool winnerSquareGame(int n)
;
; dp[i] = 存在 j 使 j*j <= i 且 dp[i - j*j] 为必败。

section .bss
dp1510: resb 100005

section .text
global winnerSquareGame
winnerSquareGame:
    push    rbx
    push    r12
    lea     rbx, [rel dp1510]
    mov     byte [rbx], 0
    mov     r12d, edi
    mov     ecx, 1
.i:
    cmp     ecx, r12d
    jg      .id
    mov     r8d, 1                   ; j
.j:
    mov     eax, r8d
    imul    eax, r8d
    cmp     eax, ecx
    jg      .jfail
    mov     edx, ecx
    sub     edx, eax
    movsxd  rdx, edx
    cmp     byte [rbx + rdx], 0
    je      .win
    inc     r8d
    jmp     .j
.win:
    movsxd  rax, ecx
    mov     byte [rbx + rax], 1
    jmp     .nx
.jfail:
    movsxd  rax, ecx
    mov     byte [rbx + rax], 0
.nx:
    inc     ecx
    jmp     .i
.id:
    movsxd  rax, r12d
    movzx   eax, byte [rbx + rax]
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

; LeetCode 403. Frog Jump
; bool canCross(int *stones, int stonesSize)
;
; dp[i][k] 表示能否用 k 步跳到第 i 块石头；转移时枚举 j<i，若 dp[j][d] 成立则
; dp[i][d-1]、dp[i][d]、dp[i][d+1] 均可达。

default rel

section .bss
align 1
dp403: resb 4002005

section .text

global canCross
canCross:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    mov     r13d, esi
    lea     r14, [rel dp403]

    cmp     r13d, 1
    jg      .check_first
    mov     eax, 1
    jmp     .ret
.check_first:
    cmp     dword [r12 + 4], 1
    je      .go
    xor     eax, eax
    jmp     .ret
.go:
    mov     eax, r13d
    imul    eax, r13d
    inc     eax
    xor     ecx, ecx
.z:
    cmp     ecx, eax
    jge     .z_done
    mov     byte [r14 + rcx], 0
    inc     ecx
    jmp     .z
.z_done:
    mov     byte [r14], 1
    mov     ebx, 1
.outer:
    cmp     ebx, r13d
    jge     .outer_done
    xor     ebp, ebp
.inner:
    cmp     ebp, ebx
    jge     .inner_done
    movsxd  rax, ebx
    mov     r8d, [r12 + rax*4]
    movsxd  rax, ebp
    sub     r8d, [r12 + rax*4]
    cmp     r8d, 0
    jle     .in_next
    cmp     r8d, r13d
    jg      .in_next
    mov     eax, ebp
    imul    eax, r13d
    add     eax, r8d
    cmp     byte [r14 + rax], 0
    je      .in_next
    mov     eax, ebx
    imul    eax, r13d
    mov     r9d, eax
    lea     r10d, [r8d - 1]
    test    r10d, r10d
    js      .k1
    lea     eax, [r9d + r10d]
    mov     byte [r14 + rax], 1
.k1:
    lea     eax, [r9d + r8d]
    mov     byte [r14 + rax], 1
    lea     r10d, [r8d + 1]
    cmp     r10d, r13d
    jg      .in_next
    lea     eax, [r9d + r10d]
    mov     byte [r14 + rax], 1
.in_next:
    inc     ebp
    jmp     .inner
.inner_done:
    inc     ebx
    jmp     .outer
.outer_done:
    mov     eax, r13d
    dec     eax
    imul    eax, r13d
    mov     r9d, eax
    xor     ecx, ecx
.ans:
    cmp     ecx, r13d
    jg      .no
    lea     eax, [r9d + ecx]
    cmp     byte [r14 + rax], 0
    jne     .yes
    inc     ecx
    jmp     .ans
.yes:
    mov     eax, 1
    jmp     .ret
.no:
    xor     eax, eax
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
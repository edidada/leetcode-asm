; LeetCode 3693. Climbing Stairs II
; int climbStairs(int n, int *costs, int costsSize)
; dp[j] = costs[j] + min_{d=1..3} (dp[j-d] + d*d)，dp[0] = 0。
;
; System V AMD64 ABI: rdi = n, rsi = costs, edx = costsSize

default rel

section .bss
align 8
dp:     resq 100005

section .text
global climbStairs
climbStairs:
    push    rbx
    push    r12
    push    r13

    mov     r12d, edi               ; n
    mov     r13, rsi                ; costs
    lea     rbx, [rel dp]
    mov     qword [rbx], 0

    mov     ecx, 1
.outer:
    cmp     ecx, r12d
    jg      .done
    mov     r8, 0x7fffffffffffffff  ; best
    mov     edx, 1                  ; d
.inner:
    cmp     edx, 3
    jg      .store
    mov     eax, ecx
    sub     eax, edx
    js      .next_d
    movsxd  rax, eax
    mov     r9, [rbx + rax*8]
    mov     eax, edx
    imul    eax, eax
    movsxd  rax, eax
    add     r9, rax
    cmp     r9, r8
    jge     .next_d
    mov     r8, r9
.next_d:
    inc     edx
    jmp     .inner

.store:
    movsxd  rax, ecx
    movsxd  r10, dword [r13 + rax*4 - 4]
    add     r8, r10
    mov     [rbx + rax*8], r8
    inc     ecx
    jmp     .outer

.done:
    movsxd  rax, r12d
    mov     rax, [rbx + rax*8]
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

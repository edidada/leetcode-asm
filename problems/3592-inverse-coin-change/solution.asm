; LeetCode 3592. Inverse Coin Change
; int *findCoins(int *numWays, int numWaysSize, int *returnSize)
; 从小到大推导面额。用已确定的面额做完全背包得到 dp[i]：
;   - 若 dp[i] == numWays[i-1]，说明 i 不是新面额；
;   - 若 dp[i] <  numWays[i-1]，说明 i 必须是一个新面额，加入后更新 dp；
;   - 若 dp[i] >  numWays[i-1]，无解。
; 所有 dp 值做上限截断，避免无解输入时溢出。
;
; System V AMD64 ABI: rdi = numWays, esi = numWaysSize, rdx = returnSize

default rel

%define INV_CAP 0x1000000000000000

section .bss
align 8
inv_dp:
    resq 105
align 4
inv_coins:
    resd 105

section .text
global findCoins
findCoins:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                 ; numWays
    mov     r13d, esi                ; n
    mov     r14, rdx                 ; returnSize
    lea     r15, [rel inv_dp]
    lea     rbx, [rel inv_coins]
    xor     r8d, r8d                 ; 面额数量
    mov     r10, INV_CAP

    mov     qword [r15], 1           ; dp[0] = 1
    mov     ecx, 1
.clr:
    cmp     ecx, r13d
    jg      .clr_done
    mov     qword [r15 + rcx*8], 0
    inc     ecx
    jmp     .clr
.clr_done:

    mov     ecx, 1                   ; 当前金额 a
.loop:
    cmp     ecx, r13d
    jg      .success

    movsxd  r9, dword [r12 + rcx*4 - 4]  ; expected
    mov     rax, qword [r15 + rcx*8]
    cmp     rax, r9
    je      .next
    jg      .invalid

    ; dp[a] < expected，a 必须成为新面额
    mov     dword [rbx + r8*4], ecx
    inc     r8d

    mov     edx, ecx                 ; j = a
.upd:
    cmp     edx, r13d
    jg      .verify
    mov     rax, qword [r15 + rdx*8]
    mov     rsi, rdx
    sub     rsi, rcx
    add     rax, qword [r15 + rsi*8]
    cmp     rax, r10
    jle     .store
    mov     rax, r10
.store:
    mov     qword [r15 + rdx*8], rax
    inc     edx
    jmp     .upd

.verify:
    mov     rax, qword [r15 + rcx*8]
    cmp     rax, r9
    jne     .invalid

.next:
    inc     ecx
    jmp     .loop

.success:
    mov     dword [r14], r8d
    lea     rax, [rel inv_coins]
    jmp     .ret

.invalid:
    mov     dword [r14], 0
    lea     rax, [rel inv_coins]

.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

; LeetCode 1155. Number of Dice Rolls With Target Sum
; int numRollsToTarget(int n, int k, int target)
;
; dp[s] 表示掷出当前骰子数后总和为 s 的方案数，转移
; next[s] = sum_{v=1..k} dp[s-v]，最后取 dp[target]，全程对 1e9+7 取模。

section .bss
align 4
ndr_cur: resd 1005
ndr_nxt: resd 1005

section .text
global numRollsToTarget
numRollsToTarget:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12d, edi
    mov     r13d, esi
    mov     r14d, edx
    lea     rbx, [rel ndr_cur]
    lea     rbp, [rel ndr_nxt]

    mov     ecx, 1005
    xor     eax, eax
    mov     rdi, rbx
    rep stosd
    mov     dword [rbx], 1

    xor     r15d, r15d
.dice:
    cmp     r15d, r12d
    jge     .dd
    mov     ecx, 1005
    xor     eax, eax
    mov     rdi, rbp
    rep stosd
    xor     r8d, r8d
.sum:
    cmp     r8d, r14d
    jg      .sumd
    movsxd  rax, r8d
    mov     r9, rax
    xor     r10d, r10d
    mov     ecx, 1
.k:
    cmp     ecx, r13d
    jg      .kd
    mov     eax, r8d
    sub     eax, ecx
    js      .kn
    movsxd  rax, eax
    mov     eax, [rbx + rax*4]
    add     r10, rax
.kn:
    inc     ecx
    jmp     .k
.kd:
    mov     rax, r10
    mov     rcx, 1000000007
    xor     edx, edx
    div     rcx
    movsxd  rax, r8d
    mov     [rbp + rax*4], edx
    inc     r8d
    jmp     .sum
.sumd:
    xchg    rbx, rbp
    inc     r15d
    jmp     .dice
.dd:
    movsxd  rax, r14d
    mov     eax, [rbx + rax*4]
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
; LeetCode 1043. Partition Array for Maximum Sum
; int maxSumAfterPartitioning(int* arr, int arrSize, int k)
;
; dp[i] = 前 i 个数的最优解；枚举最后一段的长度 len=1..k，
; dp[i] = max(dp[i], dp[i-len] + len * max(arr[i-len..i-1]))

section .bss
align 4
pas_dp: resd 512

section .text
global maxSumAfterPartitioning
maxSumAfterPartitioning:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, edx
    lea     r14, [rel pas_dp]
    mov     dword [r14], 0
    mov     r8d, 1
.i:
    cmp     r8d, r12d
    jg      .id
    xor     r15d, r15d
    xor     ebp, ebp
    mov     ecx, 1
.l:
    cmp     ecx, r13d
    jg      .ld
    cmp     ecx, r8d
    jg      .ld
    mov     eax, r8d
    sub     eax, ecx
    movsxd  rax, eax
    mov     edx, [rbx + rax*4]
    cmp     edx, ebp
    jle     .nm
    mov     ebp, edx
.nm:
    mov     eax, r8d
    sub     eax, ecx
    movsxd  rax, eax
    mov     edx, [r14 + rax*4]
    mov     eax, ebp
    imul    eax, ecx
    add     edx, eax
    cmp     edx, r15d
    jle     .nx
    mov     r15d, edx
.nx:
    inc     ecx
    jmp     .l
.ld:
    movsxd  rax, r8d
    mov     [r14 + rax*4], r15d
    inc     r8d
    jmp     .i
.id:
    movsxd  rax, r12d
    mov     eax, [r14 + rax*4]
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
; LeetCode 1049. Last Stone Weight II
; int lastStoneWeightII(int* stones, int stonesSize)
;
; 等价于把石头分成两堆使差最小 = 0/1 背包。target = sum/2，
; 用布尔可达数组做子集和，最后 sum - 2*maxReachable。

section .bss
align 4
lsw_reach: resb 3010

section .text
global lastStoneWeightII
lastStoneWeightII:
    push    rbx
    push    r12
    push    r13
    push    r14
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    xor     r13d, r13d
    xor     ecx, ecx
.s:
    cmp     ecx, r12d
    jge     .sd
    movsxd  rax, ecx
    add     r13d, [rbx + rax*4]
    inc     ecx
    jmp     .s
.sd:
    mov     r14d, r13d
    shr     r14d, 1
    lea     rdi, [rel lsw_reach]
    xor     eax, eax
    mov     ecx, r14d
    inc     ecx
    rep stosb
    lea     r10, [rel lsw_reach]
    mov     byte [r10], 1
    xor     r8d, r8d
.i:
    cmp     r8d, r12d
    jge     .id
    movsxd  rax, r8d
    mov     r9d, [rbx + rax*4]
    mov     ecx, r14d
.t:
    cmp     ecx, r9d
    jl      .td
    mov     eax, ecx
    sub     eax, r9d
    movsxd  rax, eax
    cmp     byte [r10 + rax], 0
    je      .tn
    movsxd  rax, ecx
    mov     byte [r10 + rax], 1
.tn:
    dec     ecx
    jmp     .t
.td:
    inc     r8d
    jmp     .i
.id:
    mov     ecx, r14d
.f:
    test    ecx, ecx
    js      .fd
    movsxd  rax, ecx
    cmp     byte [r10 + rax], 0
    jne     .fd
    dec     ecx
    jmp     .f
.fd:
    add     ecx, ecx
    mov     eax, r13d
    sub     eax, ecx
    add     rsp, 8
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
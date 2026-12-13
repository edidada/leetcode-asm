; LeetCode 494. Target Sum
; int findTargetSumWays(int *nums, int numsSize, int target)
;
; 正号和 P 满足 P - (total - P) = target，即 P = (target + total) / 2，
; 问题化为「子集和为 P 的方案数」的 0/1 背包计数。

default rel

section .bss
align 4
dp494: resd 20001

section .text

global findTargetSumWays
findTargetSumWays:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    mov     r13d, esi
    mov     r14d, edx                ; target

    xor     r15d, r15d               ; total
    xor     ecx, ecx
.sum:
    cmp     ecx, r13d
    jge     .sumd
    movsxd  rax, ecx
    add     r15d, [r12 + rax*4]
    inc     ecx
    jmp     .sum
.sumd:
    mov     eax, r14d
    add     eax, r15d
    test    eax, 1
    jnz     .zero
    sar     eax, 1
    js      .zero
    cmp     eax, r15d
    jg      .zero
    mov     r14d, eax                ; P

    lea     rbx, [rel dp494]
    lea     ecx, [r14 + 1]
    xor     edx, edx
.z:
    cmp     edx, ecx
    jge     .zd
    movsxd  rax, edx
    mov     dword [rbx + rax*4], 0
    inc     edx
    jmp     .z
.zd:
    mov     dword [rbx], 1
    xor     ebp, ebp
.item:
    cmp     ebp, r13d
    jge     .ret
    movsxd  rax, ebp
    mov     r8d, [r12 + rax*4]       ; v
    mov     r9d, r14d                ; j = P
.j:
    cmp     r9d, r8d
    jl      .next
    mov     eax, r9d
    sub     eax, r8d
    movsxd  rax, eax
    movsxd  rdx, r9d
    mov     ecx, [rbx + rax*4]
    add     [rbx + rdx*4], ecx
    dec     r9d
    jmp     .j
.next:
    inc     ebp
    jmp     .item
.ret:
    movsxd  rax, r14d
    mov     eax, [rbx + rax*4]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
.zero:
    xor     eax, eax
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
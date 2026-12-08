; LeetCode 3202. Find the Maximum Length of Valid Subsequence II
; int maximumLength(int *nums, int numsSize, int k)
; dp[target][residue] = 目标和余数为 target、且以 residue 结尾的最长子序列长度。
; 对每个 x（余数 rx），枚举 target：前一个余数应为 (target - rx + k) % k。

default rel

section .bss
align 8
mv_dp:
    resd 1000000

section .text
global maximumLength
maximumLength:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi
    mov     r13d, esi               ; n
    mov     r12d, edx               ; k
    test    r13d, r13d
    jle     .zero
    test    r12d, r12d
    jle     .zero

    lea     r14, [rel mv_dp]
    mov     ecx, r12d
    imul    ecx, r12d
    mov     rdi, r14
    xor     eax, eax
    rep stosd

    xor     r15d, r15d              ; i
.outer:
    cmp     r15d, r13d
    jge     .scan_init
    mov     eax, dword [rbx + r15 * 4]
    xor     edx, edx
    div     r12d
    mov     r8d, edx                ; rx = x % k
    xor     ecx, ecx                ; target
.inner:
    cmp     ecx, r12d
    jge     .next_i
    mov     eax, ecx
    imul    eax, r12d               ; target * k
    mov     edx, ecx
    sub     edx, r8d
    jns     .nonneg
    add     edx, r12d
.nonneg:
    add     eax, edx                ; idx1 = target*k + prevResidue
    mov     r9d, dword [r14 + rax * 4]
    inc     r9d
    mov     eax, ecx
    imul    eax, r12d
    add     eax, r8d                ; idx2 = target*k + rx
    cmp     dword [r14 + rax * 4], r9d
    jge     .skip
    mov     dword [r14 + rax * 4], r9d
.skip:
    inc     ecx
    jmp     .inner
.next_i:
    inc     r15d
    jmp     .outer

.scan_init:
    mov     edx, r12d
    imul    edx, r12d               ; k*k
    xor     eax, eax
    xor     ecx, ecx
.scan:
    cmp     ecx, edx
    jge     .done
    mov     r9d, dword [r14 + rcx * 4]
    cmp     r9d, eax
    cmovg   eax, r9d
    inc     ecx
    jmp     .scan
.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret
.zero:
    xor     eax, eax
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

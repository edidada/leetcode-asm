; LeetCode 4074. Maximum Product Pair With Target Sum
; int *maxProductPair(int *nums, int numsSize, int target, int *returnSize)
; 枚举所有 i != j，要求 nums[i] + nums[j] == target 且 nums[i] > nums[j]，
; 保留 64 位乘积最大的一对下标；无解返回 {-1, -1}。
;
; System V AMD64 ABI: rdi = nums, esi = n, edx = target, rcx = returnSize

default rel

section .bss
align 8
mp_out:  resd 2

section .text
global maxProductPair
maxProductPair:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    mov     r14d, edx               ; target
    mov     r15, rcx                ; returnSize
    lea     rbx, [rel mp_out]

    mov     dword [rbx], -1
    mov     dword [rbx + 4], -1
    mov     r9d, -1                 ; 最优 i
    mov     r10d, -1                ; 最优 j
    mov     r11, -1                 ; 最优乘积
    xor     r8d, r8d                ; 是否已有解

    xor     ebp, ebp                ; i
.outer:
    cmp     ebp, r13d
    jge     .done
    movsxd  rax, ebp
    mov     ecx, [r12 + rax*4]      ; a = nums[i]
    xor     esi, esi                ; j
.inner:
    cmp     esi, r13d
    jge     .nexti
    cmp     esi, ebp
    je      .nextj
    movsxd  rax, esi
    mov     edx, [r12 + rax*4]      ; b = nums[j]
    mov     eax, ecx
    add     eax, edx
    cmp     eax, r14d
    jne     .nextj
    cmp     ecx, edx                ; 要求 a > b
    jle     .nextj
    movsxd  rax, ecx
    movsxd  rdx, edx
    imul    rax, rdx                ; 64 位乘积
    test    r8d, r8d
    jz      .take
    cmp     rax, r11
    jle     .nextj
.take:
    mov     r8d, 1
    mov     r11, rax
    mov     r9d, ebp
    mov     r10d, esi
.nextj:
    inc     esi
    jmp     .inner
.nexti:
    inc     ebp
    jmp     .outer

.done:
    mov     [rbx], r9d
    mov     [rbx + 4], r10d
    mov     dword [r15], 2
    mov     rax, rbx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
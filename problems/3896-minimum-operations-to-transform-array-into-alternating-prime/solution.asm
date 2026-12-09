; LeetCode 3896. Minimum Operations to Transform Array into Alternating Prime
; int minOperations(int *nums, int numsSize)
; 偶数下标必须变成质数，奇数下标必须变成非质数；只能加 1，所以取最近的目标值。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text
; is_prime(edi) -> eax = 1/0，只动 eax/ecx/edx
is_prime:
    cmp     edi, 2
    jl      .no
    je      .yes
    test    edi, 1
    jz      .no
    mov     ecx, 3
.try:
    mov     eax, ecx
    imul    eax, ecx
    cmp     eax, edi
    jg      .yes
    mov     eax, edi
    xor     edx, edx
    div     ecx
    test    edx, edx
    jz      .no
    add     ecx, 2
    jmp     .try
.yes:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

global minOperations
minOperations:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r13, rdi                ; nums
    xor     r15d, r15d              ; 答案
    xor     r14d, r14d              ; 下标
.loop:
    cmp     r14d, esi
    jge     .done
    mov     r12d, [r13 + r14*4]     ; 原值
    mov     edi, r12d
    push    rsi
    call    is_prime
    pop     rsi
    test    eax, eax
    setnz   bl                      ; bl = 原本是质数
    test    r14d, 1
    jnz     .odd
    test    bl, bl
    jnz     .next
    mov     ebx, r12d
.pfind:
    inc     ebx
    mov     edi, ebx
    push    rsi
    call    is_prime
    pop     rsi
    test    eax, eax
    jz      .pfind
    mov     eax, ebx
    sub     eax, r12d
    add     r15d, eax
    jmp     .next
.odd:
    test    bl, bl
    jz      .next
    mov     edi, r12d
    inc     edi
    push    rsi
    call    is_prime
    pop     rsi
    test    eax, eax
    jz      .one
    add     r15d, 2                 ; 2 -> 4
    jmp     .next
.one:
    inc     r15d
.next:
    inc     r14d
    jmp     .loop
.done:
    mov     eax, r15d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
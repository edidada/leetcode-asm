; LeetCode 3918. Sum of Primes Between Number and Its Reverse
; int sumOfPrimesInRange(int n)
; 求 n 的十进制反转 r，取 [min(n,r), max(n,r)] 内所有质数之和。
;
; System V AMD64 ABI: edi = n

default rel

section .text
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

global sumOfPrimesInRange
sumOfPrimesInRange:
    push    rbx
    push    r12
    push    r13

    mov     r12d, edi               ; 原数
    mov     eax, edi
    xor     r13d, r13d              ; 反转结果
.rev:
    xor     edx, edx
    mov     ecx, 10
    div     ecx
    imul    r13d, r13d, 10
    add     r13d, edx
    test    eax, eax
    jnz     .rev

    mov     r8d, r12d               ; lo
    mov     r9d, r13d               ; hi
    cmp     r8d, r9d
    jle     .ok
    mov     r8d, r13d
    mov     r9d, r12d
.ok:
    xor     ebx, ebx                ; 和
.loop:
    cmp     r8d, r9d
    jg      .done
    mov     edi, r8d
    call    is_prime
    test    eax, eax
    jz      .next
    add     ebx, r8d
.next:
    inc     r8d
    jmp     .loop
.done:
    mov     eax, ebx
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
; LeetCode 1362. Closest Divisors
; int* closestDivisors(int num, int* returnSize)
;
; 在 num+1 和 num+2 里分别找最接近的一对因子，取差更小的一组。

section .bss
align 16
out62: resd 2

section .text
global closestDivisors
closestDivisors:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     r12d, edi                 ; num
    mov     r13, rsi                  ; returnSize
    mov     dword [r13], 2

    xor     r14d, r14d                ; 记录最佳差
    mov     r14d, 0x7FFFFFFF
    lea     r15, [rel out62]

    mov     r8d, r12d
    inc     r8d                       ; k = num+1
    mov     ecx, 2
.kk:
    ; 找 k 的平方根
    cvtsi2sd xmm0, r8d
    sqrtsd  xmm0, xmm0
    cvttsd2si rbx, xmm0
.sq1:
    mov     rax, rbx
    inc     rax
    imul    rax, rax
    cmp     rax, r8
    jle     .sq1i
    jmp     .sq2
.sq1i:
    inc     rbx
    jmp     .sq1
.sq2:
    mov     rax, rbx
    imul    rax, rax
    cmp     rax, r8
    jle     .sq2d
    dec     rbx
    jmp     .sq2
.sq2d:
    ; 从 rbx 往下找因子
.fd:
    cmp     rbx, 1
    jl      .next
    mov     rax, r8
    xor     edx, edx
    div     rbx
    test    rdx, rdx
    jz      .found
    dec     rbx
    jmp     .fd
.found:
    mov     r9, rax                   ; k / d
    mov     r10, r9
    sub     r10, rbx                  ; 差
    cmp     r10d, r14d
    jge     .next
    mov     r14d, r10d
    mov     [r15], ebx
    mov     [r15 + 4], r9d
.next:
    inc     r8d
    dec     ecx
    jnz     .kk

    mov     rax, r15
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
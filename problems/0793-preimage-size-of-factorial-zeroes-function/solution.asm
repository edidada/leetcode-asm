; LeetCode 793. Preimage Size of Factorial Zeroes Function
; int preimageSizeFZF(int k)
;
; f(n) = n/5 + n/25 + ... 是单调不减的阶梯函数，单次跳跃不超过 5，
; 所以解的数量只可能是 5 或 0。二分找最小的使 f(n) >= k 的 n，再检查 f(n) == k。

default rel

section .text

global preimageSizeFZF
preimageSizeFZF:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r14d, edi
    xor     r12, r12
    lea     r13, [r14 + r14*4]
    add     r13, 5
.search:
    cmp     r12, r13
    jge     .done
    mov     r15, r12
    add     r15, r13
    shr     r15, 1
    mov     rdi, r15
    call    .f
    cmp     eax, r14d
    jge     .hi
    lea     r12, [r15 + 1]
    jmp     .search
.hi:
    mov     r13, r15
    jmp     .search
.done:
    mov     rdi, r12
    call    .f
    cmp     eax, r14d
    jne     .zero
    mov     eax, 5
    jmp     .ret
.zero:
    xor     eax, eax
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret
.f:
    xor     ecx, ecx
    mov     r8, rdi
.f1:
    test    r8, r8
    jz      .f2
    mov     rax, r8
    xor     edx, edx
    mov     r9d, 5
    div     r9
    add     ecx, eax
    mov     r8, rax
    jmp     .f1
.f2:
    mov     eax, ecx
    ret

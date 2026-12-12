; LeetCode 1390. Four Divisors
; int sumFourDivisors(int* nums, int numsSize)
;
; 对每个数枚举到 sqrt 的因子，正好 4 个就把因子和加上。

section .text
global sumFourDivisors
sumFourDivisors:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     rbx, rdi
    mov     r12d, esi
    xor     r13d, r13d                ; 答案
    xor     r14d, r14d                ; 下标
.num:
    cmp     r14d, r12d
    jge     .done
    movsxd  rax, r14d
    mov     r15d, [rbx + rax*4]       ; v
    xor     r8d, r8d                  ; 因子个数
    xor     r9d, r9d                  ; 因子和
    mov     ecx, 1
.div:
    mov     eax, ecx
    imul    eax, ecx
    cmp     eax, r15d
    jg      .divd
    mov     eax, r15d
    xor     edx, edx
    div     ecx
    test    edx, edx
    jnz     .dn
    add     r9d, ecx
    inc     r8d
    cmp     eax, ecx
    je      .dn
    add     r9d, eax
    inc     r8d
.dn:
    cmp     r8d, 4
    jg      .next
    inc     ecx
    jmp     .div
.divd:
    cmp     r8d, 4
    jne     .next
    add     r13d, r9d
.next:
    inc     r14d
    jmp     .num
.done:
    mov     eax, r13d
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

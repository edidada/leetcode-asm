; LeetCode 2644. Find the Maximum Divisibility Score
; int maxDivScore(int *nums, int numsSize, int *divisors, int divisorsSize)
; 对每个除数统计整除个数；分数更高者胜，同分取较小除数。

default rel

section .text
global maxDivScore
maxDivScore:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    mov     r12, rdi                ; nums
    mov     r13d, esi               ; numsSize
    mov     r14, rdx                ; divisors
    mov     ebp, ecx                ; divisorsSize
    mov     r8d, -1                 ; best score
    mov     r9d, 0x7fffffff         ; best divisor
    xor     ebx, ebx                ; divisor index
.dloop:
    cmp     ebx, ebp
    jge     .done
    mov     r10d, [r14+rbx*4]       ; d
    test    r10d, r10d
    jz      .next
    xor     r11d, r11d              ; count
    xor     ecx, ecx
.nloop:
    cmp     ecx, r13d
    jge     .score
    mov     eax, [r12+rcx*4]
    xor     edx, edx
    div     r10d
    test    edx, edx
    jnz     .ncont
    inc     r11d
.ncont:
    inc     ecx
    jmp     .nloop
.score:
    cmp     r11d, r8d
    jg      .better
    jl      .next
    cmp     r10d, r9d
    jge     .next
.better:
    mov     r8d, r11d
    mov     r9d, r10d
.next:
    inc     ebx
    jmp     .dloop
.done:
    mov     eax, r9d
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
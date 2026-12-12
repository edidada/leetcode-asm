; LeetCode 1283. Find the Smallest Divisor Given a Threshold
; int smallestDivisor(int* nums, int numsSize, int threshold)
;
; 答案单调：除数越大，sum(ceil(nums[i]/d)) 越小。在 [1, max(nums)] 上二分。

section .text
global smallestDivisor
smallestDivisor:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, edx

    xor     ecx, ecx
    mov     r14d, 1
.mx:
    cmp     ecx, r12d
    jge     .bs
    mov     eax, [rbx + rcx*4]
    cmp     eax, r14d
    jle     .n
    mov     r14d, eax
.n:
    inc     ecx
    jmp     .mx

.bs:
    mov     r8d, 1                    ; lo
    mov     r9d, r14d                 ; hi
.lp:
    cmp     r8d, r9d
    jge     .fin
    mov     r15d, r8d
    add     r15d, r9d
    shr     r15d, 1                   ; mid
    mov     edi, r15d
    dec     edi                       ; mid-1
    xor     r10d, r10d
    xor     ecx, ecx
.sm:
    cmp     ecx, r12d
    jge     .cmp
    mov     eax, [rbx + rcx*4]
    add     eax, edi
    xor     edx, edx
    div     r15d
    add     r10d, eax
    cmp     r10d, r13d
    jg      .big
    inc     ecx
    jmp     .sm
.cmp:
    mov     r9d, r15d                 ; sum <= T，收缩上界
    jmp     .lp
.big:
    lea     r8d, [r15d + 1]
    jmp     .lp
.fin:
    mov     eax, r8d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
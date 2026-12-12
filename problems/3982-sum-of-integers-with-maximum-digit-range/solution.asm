; LeetCode 3982. Sum of Integers with Maximum Digit Range
; int maxDigitRange(int *nums, int numsSize)
; 逐个数求「最大数字 - 最小数字」，记录最大值，再把等于最大值的数累加。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text
; digit_range(edi) -> eax
digit_range:
    mov     eax, edi
    xor     r8d, r8d                ; 最大值初值
    mov     r9d, 9                  ; 最小值初值
    mov     r10d, 10
.loop:
    xor     edx, edx
    div     r10d
    cmp     edx, r8d
    jle     .nomax
    mov     r8d, edx
.nomax:
    cmp     edx, r9d
    jge     .nomin
    mov     r9d, edx
.nomin:
    test    eax, eax
    jnz     .loop
    mov     eax, r8d
    sub     eax, r9d
    ret

global maxDigitRange
maxDigitRange:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    mov     r14d, -1                ; 最大 digit range
    xor     ebx, ebx
    xor     r15d, r15d
.first:
    cmp     r15d, r13d
    jge     .sum
    movsxd  rax, r15d
    mov     edi, [r12 + rax*4]
    call    digit_range
    cmp     eax, r14d
    jle     .n1
    mov     r14d, eax
.n1:
    inc     r15d
    jmp     .first
.sum:
    xor     eax, eax                ; 总和
    xor     r15d, r15d
.each:
    cmp     r15d, r13d
    jge     .done
    movsxd  rdx, r15d
    mov     r8d, [r12 + rdx*4]
    mov     edi, r8d
    push    r8
    call    digit_range
    pop     r8
    cmp     eax, r14d
    jne     .next
    add     ebx, r8d
.next:
    inc     r15d
    jmp     .each
.done:
    mov     eax, ebx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
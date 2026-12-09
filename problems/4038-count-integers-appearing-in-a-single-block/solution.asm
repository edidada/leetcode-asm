; LeetCode 4038. Count Integers Appearing in a Single Block
; int countSpecialIntegers(int *nums, int numsSize)
; 对每个首次出现的值统计它形成多少个连续块，块数恰为 1 时计入答案。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text
global countSpecialIntegers
countSpecialIntegers:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    xor     r14d, r14d              ; 答案
    xor     ecx, ecx                ; i
.outer:
    cmp     ecx, r13d
    jge     .done
    ; 只处理首次出现
    test    ecx, ecx
    jz      .first
    mov     eax, ecx
    dec     eax
    cdqe
    mov     r15d, [r12 + rax*4]
    movsxd  rax, ecx
    cmp     r15d, [r12 + rax*4]
    je      .outernext
.first:
    movsxd  rax, ecx
    mov     r15d, [r12 + rax*4]     ; 值
    xor     r8d, r8d                ; 块数
    xor     edx, edx                ; j
.inner:
    cmp     edx, r13d
    jge     .check
    movsxd  rax, edx
    cmp     [r12 + rax*4], r15d
    jne     .innernenext
    test    edx, edx
    jz      .newblock
    mov     esi, edx
    dec     esi
    movsxd  rsi, esi
    cmp     [r12 + rsi*4], r15d
    je      .innernenext
.newblock:
    inc     r8d
.innernenext:
    inc     edx
    jmp     .inner
.check:
    cmp     r8d, 1
    jne     .outernext
    inc     r14d
.outernext:
    inc     ecx
    jmp     .outer
.done:
    mov     eax, r14d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
; LeetCode 633. Sum of Square Numbers
; bool judgeSquareSum(int c)
; 双指针：a 从 0 开始，b 从 floor(sqrt(c)) 开始，平方和用 64 位比较。
;
; System V AMD64 ABI: edi = c, 返回值 al

default rel

section .text
global judgeSquareSum
judgeSquareSum:
    mov     r9d, edi                ; c (zero-extended)
    xor     r8d, r8d                ; b = 0

.find_sqrt:
    lea     eax, [r8 + 1]
    mov     rdx, rax
    imul    rdx, rax
    cmp     rdx, r9
    jg      .search
    inc     r8d
    jmp     .find_sqrt

.search:
    xor     ecx, ecx                ; a = 0
.loop:
    cmp     ecx, r8d
    jg      .false

    mov     eax, ecx
    imul    rax, rax
    mov     edx, r8d
    imul    rdx, rdx
    add     rax, rdx

    cmp     rax, r9
    je      .true
    jl      .increase_a
    dec     r8d
    jmp     .loop

.increase_a:
    inc     ecx
    jmp     .loop

.true:
    mov     eax, 1
    ret

.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

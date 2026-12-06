; LeetCode 1551. Minimum Operations to Make Array Equal
; int minOperationsEqual(int n)
; 数组为 1,3,5,...。一次操作把一个元素加 1、另一个减 1，最少操作数就是把
; 较大的一半降低到平均值所需的差额之和：sum(n-1-2i)，i = 0..n/2-1。
;
; System V AMD64 ABI: edi = n

default rel

section .text
global minOperationsEqual
minOperationsEqual:
    xor     eax, eax                ; 答案
    mov     ecx, edi
    shr     ecx, 1                  ; n / 2
    xor     edx, edx                ; i
.loop:
    cmp     edx, ecx
    jge     .done
    mov     r8d, edi
    sub     r8d, 1                  ; n - 1
    lea     r9d, [rdx*2]
    sub     r8d, r9d                ; n - 1 - 2i
    add     eax, r8d
    inc     edx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

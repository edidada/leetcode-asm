; LeetCode 1137. N-th Tribonacci Number
; int tribonacci(int n)
; 迭代计算 T0 = 0, T1 = 1, T2 = 1, Tn = Tn-1 + Tn-2 + Tn-3。
;
; System V AMD64 ABI: edi = n, 返回值 eax

default rel

section .text
global tribonacci
tribonacci:
    cmp     edi, 1
    jle     .small                  ; n <= 1 时直接返回 n

    xor     eax, eax                ; a = T0
    mov     ecx, 1                  ; b = T1
    mov     edx, 1                  ; c = T2
    mov     r8d, 2                  ; i = 2

.loop:
    cmp     r8d, edi
    jge     .done                   ; i >= n 时 c 就是答案
    lea     r9d, [rax + rcx]
    add     r9d, edx                ; next = a + b + c
    mov     eax, ecx
    mov     ecx, edx
    mov     edx, r9d
    inc     r8d
    jmp     .loop

.done:
    mov     eax, edx
    ret

.small:
    mov     eax, edi
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

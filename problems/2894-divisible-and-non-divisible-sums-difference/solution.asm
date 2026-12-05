; LeetCode 2894. Divisible and Non-divisible Sums Difference
; int differenceOfSums(int n, int m)
; 遍历 1..n：不能被 m 整除的累加到结果，能被 m 整除的从结果中减去。
;
; System V AMD64 ABI: edi = n, esi = m, 返回值 eax

default rel

section .text
global differenceOfSums
differenceOfSums:
    xor     r9d, r9d                ; result
    mov     ecx, 1
.loop:
    cmp     ecx, edi
    jg      .done
    mov     eax, ecx
    xor     edx, edx
    div     esi                     ; edx = i % m
    test    edx, edx
    jz      .divisible
    add     r9d, ecx
    jmp     .next
.divisible:
    sub     r9d, ecx
.next:
    inc     ecx
    jmp     .loop
.done:
    mov     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

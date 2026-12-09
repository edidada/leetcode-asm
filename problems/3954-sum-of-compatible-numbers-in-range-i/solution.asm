; LeetCode 3954. Sum of Compatible Numbers in Range I
; int sumOfGoodIntegers(int n, int k)
; 枚举 [n-k, n+k] 中的正整数，筛掉与 n 有公共置位的数，其余累加。
;
; System V AMD64 ABI: edi = n, esi = k

default rel

section .text
global sumOfGoodIntegers
sumOfGoodIntegers:
    mov     r8d, edi
    sub     r8d, esi                ; lo
    cmp     r8d, 1
    jge     .ok
    mov     r8d, 1
.ok:
    mov     r9d, edi
    add     r9d, esi                ; hi
    xor     eax, eax                ; 和
.loop:
    cmp     r8d, r9d
    jg      .done
    mov     edx, r8d
    and     edx, edi
    jnz     .next
    add     eax, r8d
.next:
    inc     r8d
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
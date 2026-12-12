; LeetCode 829. Consecutive Numbers Sum
; int consecutiveNumbersSum(int n)
;
; N 能表示成连续正整数之和的方案数 = N 的奇因子个数。
; 先把 2 的因子全部除掉，再统计约数个数。

section .text
global consecutiveNumbersSum
consecutiveNumbersSum:
    mov     eax, edi
    test    eax, eax
    jle     .zero
.even:
    test    eax, 1
    jnz     .odd
    shr     eax, 1
    jmp     .even
.odd:
    xor     r8d, r8d           ; 约数个数
    mov     ecx, 1
.divl:
    mov     edx, ecx
    imul    edx, ecx           ; i*i
    cmp     edx, eax
    jg      .done
    mov     r9d, eax
    xor     edx, edx
    div     ecx
    test    edx, edx
    jnz     .next
    inc     r8d                ; i 是约数
    ; 商 != i 时再加一个
    cmp     eax, ecx
    je      .next
    inc     r8d
.next:
    mov     eax, r9d
    inc     ecx
    jmp     .divl
.done:
    mov     eax, r8d
    ret
.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
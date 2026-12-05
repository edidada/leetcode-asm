; LeetCode 1175. Prime Arrangements
; int numPrimeArrangements(int n)
; 统计 1..n 中的质数个数 p，答案为 p! * (n-p)! mod 1000000007。
;
; System V AMD64 ABI: edi = n, 返回值 eax

default rel

section .text
global numPrimeArrangements
numPrimeArrangements:
    ; 试除法统计质数个数
    xor     r8d, r8d                ; p = 0
    mov     ecx, 2                  ; x
.outer:
    cmp     ecx, edi
    jg      .factorials
    mov     r9d, 1                  ; is_prime = 1
    mov     r10d, 2                 ; d = 2
.inner:
    mov     eax, r10d
    imul    eax, eax
    cmp     eax, ecx
    jg      .prime_done
    mov     eax, ecx
    xor     edx, edx
    div     r10d
    test    edx, edx
    jz      .not_prime
    inc     r10d
    jmp     .inner
.not_prime:
    xor     r9d, r9d
.prime_done:
    test    r9d, r9d
    jz      .next
    inc     r8d
.next:
    inc     ecx
    jmp     .outer

.factorials:
    mov     r11d, 1                 ; result = 1
    mov     r9d, 1                  ; i
.fact_p:
    cmp     r9d, r8d
    jg      .fact_q_init
    mov     rax, r11
    imul    rax, r9
    xor     edx, edx
    mov     r10d, 1000000007
    div     r10d
    mov     r11d, edx
    inc     r9d
    jmp     .fact_p

.fact_q_init:
    mov     ecx, edi
    sub     ecx, r8d                ; n - p
    mov     r9d, 1
.fact_q:
    cmp     r9d, ecx
    jg      .done
    mov     rax, r11
    imul    rax, r9
    xor     edx, edx
    mov     r10d, 1000000007
    div     r10d
    mov     r11d, edx
    inc     r9d
    jmp     .fact_q

.done:
    mov     eax, r11d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

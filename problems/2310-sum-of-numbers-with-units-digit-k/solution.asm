; LeetCode 2310. Sum of Numbers With Units Digit K
; int minimumNumbers(int num, int k)
; 枚举数字个数 count = 1..10。
; 若 count 个数都以 k 为个位，它们贡献的个位部分是 count * k。
; 只要 count * k <= num 且 (num - count * k) % 10 == 0，
; 剩余部分可以用整十数补齐，当前 count 就是合法答案。
; 从小到大枚举，第一个合法值即最少个数。
;
; System V AMD64 ABI: edi = num, esi = k, 返回值 eax

default rel

section .text
global minimumNumbers
minimumNumbers:
    test    edi, edi
    jz      .zero
    mov     ecx, 1
.loop:
    cmp     ecx, 10
    jg      .fail
    mov     eax, ecx
    imul    eax, esi                    ; count * k
    cmp     eax, edi
    jg      .next
    mov     edx, edi
    sub     edx, eax
    mov     eax, edx
    xor     edx, edx
    mov     r8d, 10
    div     r8d
    test    edx, edx
    jz      .found
.next:
    inc     ecx
    jmp     .loop
.found:
    mov     eax, ecx
    ret
.fail:
    mov     eax, -1
    ret
.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

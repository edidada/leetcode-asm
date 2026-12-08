; LeetCode 3233. Find the Count of Numbers Which Are Not Special
; int nonSpecialCount(int l, int r)
; “特殊数”是某个质数的平方。统计 [l, r] 内的质数平方个数，
; 再用区间长度减去它即可。
;
; System V AMD64 ABI: edi = l, esi = r

default rel

section .text
global nonSpecialCount
nonSpecialCount:
    mov     r8d, esi
    sub     r8d, edi
    inc     r8d                     ; total = r - l + 1
    xor     r9d, r9d                ; special count = 0
    mov     ecx, 2                  ; i = 2

.outer:
    mov     eax, ecx
    imul    eax, eax                ; sq = i * i
    cmp     eax, esi
    jg      .done
    cmp     eax, edi
    jl      .next                   ; sq < l，不在区间内

    ; 判断 i 是否为质数
    mov     r11d, ecx
    cmp     r11d, 2
    jl      .next
    mov     r10d, 2
.prime:
    mov     eax, r10d
    imul    eax, eax
    cmp     eax, r11d
    jg      .is_prime
    mov     eax, r11d
    xor     edx, edx
    div     r10d
    test    edx, edx
    jz      .next                   ; 合数
    inc     r10d
    jmp     .prime

.is_prime:
    inc     r9d
.next:
    inc     ecx
    jmp     .outer

.done:
    mov     eax, r8d
    sub     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

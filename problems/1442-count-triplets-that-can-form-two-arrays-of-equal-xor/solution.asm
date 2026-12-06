; LeetCode 1442. Count Triplets That Can Form Two Arrays of Equal XOR
; int countTriplets(int *arr, int arrSize)
; 固定 i，枚举 k 并累计前缀异或；区间异或为 0 时贡献 k - i 个切分点。
;
; System V AMD64 ABI: rdi = arr, esi = arrSize

default rel

section .text
global countTriplets
countTriplets:
    xor     eax, eax                ; 答案
    xor     ecx, ecx                ; i
.outer:
    cmp     ecx, esi
    jge     .done
    xor     r8d, r8d                ; xor(i..k)
    mov     r9d, ecx                ; k = i
.inner:
    cmp     r9d, esi
    jge     .next_i
    xor     r8d, dword [rdi + r9*4]
    jnz     .continue
    mov     r10d, r9d
    sub     r10d, ecx               ; k - i
    add     eax, r10d
.continue:
    inc     r9d
    jmp     .inner
.next_i:
    inc     ecx
    jmp     .outer

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

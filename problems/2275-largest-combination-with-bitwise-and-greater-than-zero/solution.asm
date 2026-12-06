; LeetCode 2275. Largest Combination With Bitwise AND Greater Than Zero
; int largestCombination(int *candidates, int candidatesSize)
; 若一组数的按位与大于 0，则至少存在一个二进制位，
; 这组里所有数在该位上都为 1。因此枚举每个二进制位，
; 统计该位为 1 的数的个数，取最大值就是答案。
;
; System V AMD64 ABI: rdi = candidates, esi = candidatesSize, 返回值 eax

default rel

section .text
global largestCombination
largestCombination:
    xor     eax, eax                    ; best
    xor     r8d, r8d                    ; bit
.bit_loop:
    cmp     r8d, 31
    jge     .done
    xor     ecx, ecx                    ; count
    xor     edx, edx                    ; i
.scan:
    cmp     edx, esi
    jge     .check
    mov     r9d, dword [rdi + rdx*4]
    bt      r9d, r8d
    jnc     .next_one
    inc     ecx
.next_one:
    inc     edx
    jmp     .scan
.check:
    cmp     ecx, eax
    jle     .next_bit
    mov     eax, ecx
.next_bit:
    inc     r8d
    jmp     .bit_loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

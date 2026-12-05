; LeetCode 2206. Divide Array Into Equal Pairs
; bool divideArray(int *nums, int numsSize)
; 能两两配对当且仅当每个值出现的次数都是偶数。
; 用奇偶翻转来统计，最后检查是否全部归零。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .bss
align 4
pair_parity:
    resd 501

section .text
global divideArray
divideArray:
    lea     r8, [rel pair_parity]
    xor     ecx, ecx

.zero:
    cmp     ecx, 501
    jge     .count_start
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    jmp     .zero

.count_start:
    xor     ecx, ecx
.count:
    cmp     ecx, esi
    jge     .verify
    mov     edx, dword [rdi + rcx*4]
    xor     dword [r8 + rdx*4], 1   ; 翻转出现次数的奇偶性
    inc     ecx
    jmp     .count

.verify:
    xor     ecx, ecx
.vloop:
    cmp     ecx, 501
    jge     .true
    cmp     dword [r8 + rcx*4], 0
    jne     .false
    inc     ecx
    jmp     .vloop

.true:
    mov     eax, 1
    ret
.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

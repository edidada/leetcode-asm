; LeetCode 2176. Count Equal and Divisible Pairs in an Array
; int countPairsDivisible(int *nums, int numsSize, int k)
; 枚举所有 i < j，同时满足 nums[i] == nums[j] 且 (i * j) % k == 0。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k

default rel

section .text
global countPairsDivisible
countPairsDivisible:
    mov     r11d, edx               ; 保存 k
    xor     r9d, r9d                ; 计数
    xor     ecx, ecx                ; i
.outer:
    lea     r8d, [rcx + 1]          ; j = i + 1
.inner:
    cmp     r8d, esi
    jge     .next_i
    mov     eax, dword [rdi + rcx*4]
    cmp     eax, dword [rdi + r8*4]
    jne     .next_j
    mov     eax, ecx
    imul    eax, r8d                ; i * j
    xor     edx, edx
    div     r11d
    test    edx, edx
    jnz     .next_j
    inc     r9d
.next_j:
    inc     r8d
    jmp     .inner
.next_i:
    inc     ecx
    cmp     ecx, esi
    jl      .outer
    mov     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

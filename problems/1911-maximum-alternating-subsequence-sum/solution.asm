; LeetCode 1911. Maximum Alternating Subsequence Sum
; long long maxAlternatingSum(int *nums, int numsSize)
; 动态规划：even/odd 分别表示长度为偶数/奇数的子序列的最大交替和。
; 转移：new_even = max(even, odd + x)，new_odd = max(odd, even - x)。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 rax

default rel

section .text
global maxAlternatingSum
maxAlternatingSum:
    xor     r8d, r8d                ; even = 0
    xor     r9d, r9d                ; odd = 0
    xor     ecx, ecx
    test    esi, esi
    jle     .done

.loop:
    movsxd  rax, dword [rdi + rcx*4]
    mov     r11, r8                 ; 保存旧 even
    mov     r10, r9
    add     r10, rax                ; old odd + x
    cmp     r8, r10
    cmovl   r8, r10                 ; even = max(even, odd + x)
    mov     r10, r11
    sub     r10, rax                ; old even - x
    cmp     r9, r10
    cmovl   r9, r10                 ; odd = max(odd, even - x)
    inc     ecx
    cmp     ecx, esi
    jl      .loop

.done:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

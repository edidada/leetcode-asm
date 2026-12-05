; LeetCode 3364. Minimum Positive Sum Subarray
; int minimumSumSubarray(int *nums, int numsSize, int l, int r)
; 枚举起点，向后再枚举长度 1..r，对长度在 [l, r] 内的正和取最小。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = l, ecx = r

default rel

section .text
global minimumSumSubarray
minimumSumSubarray:
    mov     r10d, 0x7fffffff        ; best = INT_MAX
    xor     r8d, r8d                ; 起点 i

.outer:
    cmp     r8d, esi
    jge     .done
    xor     r9d, r9d                ; 窗口和
    mov     r11d, 1                 ; 窗口长度

.inner:
    cmp     r11d, ecx
    jg      .next_start
    lea     eax, [r8 + r11 - 1]
    cmp     eax, esi
    jge     .next_start             ; 超出数组范围
    add     r9d, dword [rdi + rax*4]
    cmp     r11d, edx
    jl      .continue               ; 长度小于 l
    test    r9d, r9d
    jle     .continue               ; 只考虑正和
    cmp     r9d, r10d
    cmovl   r10d, r9d
.continue:
    inc     r11d
    jmp     .inner

.next_start:
    inc     r8d
    jmp     .outer

.done:
    cmp     r10d, 0x7fffffff
    jne     .ret
    mov     r10d, -1                ; 不存在正和子数组
.ret:
    mov     eax, r10d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

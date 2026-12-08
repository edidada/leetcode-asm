; LeetCode 3282. Reach End of Array With Max Score
; long long findMaximumScore(int *nums, int numsSize)
; 路径每覆盖一步 p，贡献来自路径上不超过 p 的最大 nums 值，
; 因此答案 = sum_{p=0}^{n-2} max(nums[0..p])。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 rax

default rel

section .text
global findMaximumScore
findMaximumScore:
    xor     eax, eax                ; 答案
    xor     ecx, ecx                ; i
    mov     edx, 0x80000000         ; 前缀最大值（支持负数）
    lea     r8d, [rsi - 1]
.loop:
    cmp     ecx, r8d
    jge     .done
    mov     r9d, dword [rdi + rcx*4]
    cmp     r9d, edx
    jle     .nomax
    mov     edx, r9d
.nomax:
    movsxd  r10, edx
    add     rax, r10
    inc     ecx
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

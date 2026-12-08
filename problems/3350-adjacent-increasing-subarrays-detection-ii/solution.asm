; LeetCode 3350. Adjacent Increasing Subarrays Detection II
; int maxIncreasingSubarrays(int *nums, int numsSize)
; 把数组划分成若干个极大严格递增段。答案来自两种切分：
;   1. 同一段内切出两段：floor(len / 2)
;   2. 相邻两段之间切分：min(prevLen, curLen)
; 扫描一遍，随时更新最大值。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global maxIncreasingSubarrays
maxIncreasingSubarrays:
    cmp     esi, 2
    jl      .zero
    xor     eax, eax                ; answer
    xor     ecx, ecx                ; 当前段起点
    xor     edx, edx                ; prev 段长度
    mov     r8d, 1                  ; i

.loop:
    cmp     r8d, esi
    jge     .last_run
    mov     r9d, dword [rdi + r8*4 - 4]
    mov     r10d, dword [rdi + r8*4]
    cmp     r9d, r10d
    jl      .continue
    mov     r11d, r8d
    sub     r11d, ecx               ; 当前段长度
    mov     r9d, r11d
    shr     r9d, 1
    cmp     r9d, eax
    cmovg   eax, r9d
    test    edx, edx
    jz      .no_prev
    mov     r9d, edx
    cmp     r9d, r11d
    cmovg   r9d, r11d
    cmp     r9d, eax
    cmovg   eax, r9d
.no_prev:
    mov     edx, r11d
    mov     ecx, r8d
.continue:
    inc     r8d
    jmp     .loop

.last_run:
    mov     r11d, esi
    sub     r11d, ecx
    mov     r9d, r11d
    shr     r9d, 1
    cmp     r9d, eax
    cmovg   eax, r9d
    test    edx, edx
    jz      .ret
    mov     r9d, edx
    cmp     r9d, r11d
    cmovg   r9d, r11d
    cmp     r9d, eax
    cmovg   eax, r9d
.ret:
    ret
.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

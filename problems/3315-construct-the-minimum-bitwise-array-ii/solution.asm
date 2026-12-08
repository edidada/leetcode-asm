; LeetCode 3315. Construct the Minimum Bitwise Array II
; int *minBitwiseArray(int *nums, int numsSize, int *returnSize)
; 设 n 末尾连续 1 的个数为 t（n 为奇数时 t >= 1），则最小解为
;   x = n - 2^(t-1)
; 偶数（题目中只有 2）无解，返回 -1。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

default rel

section .bss
align 4
t3315_res:
    resd 1005

section .text
global minBitwiseArray
minBitwiseArray:
    mov     dword [rdx], esi        ; *returnSize = numsSize
    lea     r8, [rel t3315_res]
    xor     r11d, r11d              ; i
.loop:
    cmp     r11d, esi
    jge     .done
    mov     eax, dword [rdi + r11*4]
    xor     r9d, r9d                ; t
.trail:
    cmp     r9d, 31
    ja      .none
    bt      eax, r9d
    jnc     .calc
    inc     r9d
    jmp     .trail
.calc:
    test    r9d, r9d
    jz      .none                   ; 偶数
    dec     r9d
    mov     ecx, r9d
    mov     r10d, 1
    shl     r10d, cl                ; 2^(t-1)
    mov     edx, eax
    sub     edx, r10d
    mov     dword [r8 + r11*4], edx
    jmp     .next
.none:
    mov     dword [r8 + r11*4], -1
.next:
    inc     r11d
    jmp     .loop
.done:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

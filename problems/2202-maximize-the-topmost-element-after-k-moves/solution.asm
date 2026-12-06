; LeetCode 2202. Maximize the Topmost Element After K Moves
; int maximumTop(int *nums, int numsSize, int k)
; 两步思考：先移除 k-1 个元素，再把其中最大的放回顶部；或者直接移除
; k 个元素，让 nums[k] 成为顶部。只有一个元素时，奇数步必然清空。
;
; 注意 k = 0 时可以直接返回 nums[0]。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k

default rel

section .text
global maximumTop
maximumTop:
    test    edx, edx
    jz      .first

    cmp     esi, 1
    jne     .general

    ; 只有一个元素：奇数步后为空
    test    edx, 1
    jnz     .minus_one
    mov     eax, dword [rdi]
    ret
.minus_one:
    mov     eax, -1
    ret

.first:
    mov     eax, dword [rdi]
    ret

.general:
    mov     eax, -1                 ; 目前的最大值
    mov     ecx, edx
    dec     ecx                     ; k - 1
    cmp     ecx, esi
    jle     .lim_ready
    mov     ecx, esi
.lim_ready:
    xor     r8d, r8d
.loop:
    cmp     r8d, ecx
    jge     .after
    mov     r9d, dword [rdi + r8*4]
    cmp     r9d, eax
    cmovg   eax, r9d
    inc     r8d
    jmp     .loop

.after:
    cmp     edx, esi
    jge     .done
    mov     r9d, dword [rdi + rdx*4]
    cmp     r9d, eax
    cmovg   eax, r9d
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

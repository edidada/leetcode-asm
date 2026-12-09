; LeetCode 3925. Concatenate Array With Reverse
; int *concatWithReverse(int *nums, int numsSize, int *returnSize)
; 长度 2n：前半段照抄，后半段按 nums[n-1-i] 倒序放置。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

default rel

section .bss
align 8
cc_out:     resd 200005

section .text
global concatWithReverse
concatWithReverse:
    push    rbx
    mov     rbx, rdx                ; returnSize
    lea     r8, [rel cc_out]
    xor     ecx, ecx
.copy:
    cmp     ecx, esi
    jge     .done
    movsxd  rax, ecx
    mov     r9d, [rdi + rax*4]
    mov     [r8 + rax*4], r9d        ; ans[i] = nums[i]
    mov     edx, esi
    dec     edx
    sub     edx, ecx
    add     edx, esi                 ; n - 1 - i + n
    movsxd  rdx, edx
    mov     [r8 + rdx*4], r9d
    inc     ecx
    jmp     .copy
.done:
    lea     eax, [rsi + rsi]
    mov     [rbx], eax
    mov     rax, r8
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
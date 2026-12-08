; LeetCode 3379. Transformed Array
; int *constructTransformedArray(int *nums, int numsSize, int *returnSize)
; result[i] = nums[((i + nums[i]) % n + n) % n]，用静态数组返回。
;
; System V AMD64 ABI: rdi = nums, esi = n, rdx = returnSize

default rel

section .bss
align 4
ta_res:
    resd 1000

section .text
global constructTransformedArray
constructTransformedArray:
    mov     r11, rdi                ; nums
    lea     r8, [rel ta_res]

    ; 清空结果缓冲区
    mov     rdi, r8
    xor     eax, eax
    mov     ecx, esi
    rep stosd
    mov     rdi, r11

    mov     dword [rdx], esi        ; *returnSize = n

    xor     r10d, r10d              ; i
.loop:
    cmp     r10d, esi
    jge     .done
    mov     ecx, dword [rdi + r10*4] ; x = nums[i]
    lea     r9d, [r10 + rcx]        ; s = i + x

    mov     eax, r9d
    cdq
    idiv    esi                     ; edx = s % n
    mov     eax, edx
    add     eax, esi
    cmp     eax, esi
    jl      .mod_ok
    sub     eax, esi
.mod_ok:
    mov     ecx, dword [rdi + rax*4]
    mov     dword [r8 + r10*4], ecx
    inc     r10d
    jmp     .loop
.done:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

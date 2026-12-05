; LeetCode 198. House Robber
; int rob(int *nums, int numsSize)
; cur = max(prev1, prev2 + nums[i])。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global rob
rob:
    test    esi, esi
    jle     .zero
    xor     eax, eax                ; prev2
    xor     edx, edx                ; prev1
    xor     ecx, ecx                ; i

.loop:
    mov     r8d, dword [rdi + rcx*4]
    lea     r9d, [rax + r8]         ; prev2 + nums[i]
    cmp     r9d, edx
    cmovl   r9d, edx                ; cur = max(candidate, prev1)
    mov     eax, edx                ; prev2 = prev1
    mov     edx, r9d                ; prev1 = cur
    inc     ecx
    cmp     ecx, esi
    jl      .loop

    mov     eax, edx
    ret

.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

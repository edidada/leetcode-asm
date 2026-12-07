; LeetCode 34. Find First and Last Position of Element in Sorted Array
; int *searchRange(int *nums, int numsSize, int target, int *returnSize)
; 两次二分求左右边界。
;
; System V AMD64 ABI: rdi = nums, esi = n, edx = target, rcx = returnSize

default rel

section .bss
align 4
sr_res:
    resd 2

section .text
global searchRange
searchRange:
    push    rbx
    lea     r11, [rel sr_res]
    mov     eax, -1
    mov     dword [r11], eax
    mov     dword [r11 + 4], eax
    mov     dword [rcx], 2
    test    esi, esi
    jz      .out
    xor     r8d, r8d
    mov     r9d, esi
    dec     r9d
    mov     r10d, -1
.lb:
    cmp     r8d, r9d
    jg      .lb_done
    mov     eax, r8d
    add     eax, r9d
    shr     eax, 1
    mov     ecx, dword [rdi + rax * 4]
    cmp     ecx, edx
    jl      .lb_right
    mov     r10d, eax
    mov     r9d, eax
    dec     r9d
    jmp     .lb
.lb_right:
    mov     r8d, eax
    inc     r8d
    jmp     .lb
.lb_done:
    test    r10d, r10d
    js      .out
    mov     eax, dword [rdi + r10 * 4]
    cmp     eax, edx
    jne     .out
    mov     dword [r11], r10d
    xor     r8d, r8d
    mov     r9d, esi
    dec     r9d
    mov     ebx, -1
.ub:
    cmp     r8d, r9d
    jg      .ub_done
    mov     eax, r8d
    add     eax, r9d
    shr     eax, 1
    mov     ecx, dword [rdi + rax * 4]
    cmp     ecx, edx
    jle     .ub_right
    mov     r9d, eax
    dec     r9d
    jmp     .ub
.ub_right:
    mov     ebx, eax
    mov     r8d, eax
    inc     r8d
    jmp     .ub
.ub_done:
    mov     dword [r11 + 4], ebx
.out:
    mov     rax, r11
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

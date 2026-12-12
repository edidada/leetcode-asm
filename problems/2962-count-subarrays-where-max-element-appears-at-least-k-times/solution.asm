; LeetCode 2962. Count Subarrays Where Max Element Appears at Least K Times
; long long countSubarrays(int* nums, int numsSize, int k)
;
default rel

section .text
global countSubarrays
countSubarrays:
    push    rbx
    mov     ebx, edx
    xor     r8d, r8d
    xor     ecx, ecx
.mx:
    cmp     ecx, esi
    jge     .mxd
    movsxd  rdx, ecx
    mov     r11d, [rdi + rdx*4]
    cmp     r11d, r8d
    jle     .mxn
    mov     r8d, r11d
.mxn:
    inc     ecx
    jmp     .mx
.mxd:
    xor     eax, eax
    xor     r9d, r9d
    xor     r10d, r10d
    xor     ecx, ecx
.l:
    cmp     ecx, esi
    jge     .ld
    movsxd  rdx, ecx
    mov     r11d, [rdi + rdx*4]
    cmp     r11d, r8d
    jne     .sh
    inc     r9d
.sh:
    cmp     r9d, ebx
    jl      .nx
.w:
    movsxd  rdx, r10d
    mov     r11d, [rdi + rdx*4]
    cmp     r11d, r8d
    jne     .w1
    dec     r9d
.w1:
    inc     r10d
    mov     edx, esi
    sub     edx, ecx
    movsxd  rdx, edx
    add     rax, rdx
    cmp     r9d, ebx
    jge     .w
.nx:
    inc     ecx
    jmp     .l
.ld:
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

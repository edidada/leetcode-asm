; LeetCode 3737. Count Subarrays With Majority Element I
; int countMajoritySubarrays(int* nums, int numsSize, int target)
;
default rel

section .text
global countMajoritySubarrays
countMajoritySubarrays:
    push    rbx
    push    rbp
    push    r12
    push    r13
    mov     r12d, esi
    mov     r13d, edx
    xor     r8d, r8d
    xor     r9d, r9d
.ol:
    cmp     r8d, r12d
    jge     .od
    mov     ebx, r8d
    xor     ebp, ebp
.ir:
    cmp     ebx, r12d
    jge     .nol
    movsxd  rax, ebx
    cmp     dword [rdi + rax*4], r13d
    jne     .nn
    inc     ebp
.nn:
    mov     eax, ebx
    sub     eax, r8d
    inc     eax
    mov     ecx, ebp
    add     ecx, ecx
    cmp     ecx, eax
    jle     .nx
    inc     r9d
.nx:
    inc     ebx
    jmp     .ir
.nol:
    inc     r8d
    jmp     .ol
.od:
    mov     eax, r9d
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

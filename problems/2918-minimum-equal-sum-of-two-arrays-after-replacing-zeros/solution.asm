; LeetCode 2918. Minimum Equal Sum of Two Arrays After Replacing Zeros
; long long minSum(int* nums1, int nums1Size, int* nums2, int nums2Size)
;
default rel

section .text
global minSum
minSum:
    push    rbx
    xor     r8, r8
    xor     r9d, r9d
    xor     r10d, r10d
.l1:
    cmp     r10d, esi
    jge     .l1d
    movsxd  rax, r10d
    mov     eax, [rdi + rax*4]
    test    eax, eax
    jz      .z1
    cdqe
    add     r8, rax
    jmp     .n1
.z1:
    inc     r9d
.n1:
    inc     r10d
    jmp     .l1
.l1d:
    xor     r11, r11
    xor     ebx, ebx
    xor     r10d, r10d
.l2:
    cmp     r10d, ecx
    jge     .l2d
    movsxd  rax, r10d
    mov     eax, [rdx + rax*4]
    test    eax, eax
    jz      .z2
    cdqe
    add     r11, rax
    jmp     .n2
.z2:
    inc     ebx
.n2:
    inc     r10d
    jmp     .l2
.l2d:
    mov     eax, r9d
    add     r8, rax
    mov     eax, ebx
    add     r11, rax
    test    r9d, r9d
    jnz     .z1nz
    test    ebx, ebx
    jnz     .only2
    cmp     r8, r11
    jne     .m1
    mov     rax, r8
    jmp     .ret
.only2:
    cmp     r8, r11
    jl      .m1
    mov     rax, r8
    jmp     .ret
.z1nz:
    test    ebx, ebx
    jz      .only1
    mov     rax, r8
    cmp     r11, rax
    jle     .ret
    mov     rax, r11
    jmp     .ret
.only1:
    cmp     r11, r8
    jl      .m1
    mov     rax, r11
    jmp     .ret
.m1:
    mov     rax, -1
.ret:
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

; LeetCode 3724. Minimum Operations to Transform Array
; long long minOperations(int* nums1, int nums1Size, int* nums2, int* nums2Size)
;
default rel

section .text
global minOperations
minOperations:
    push    rbx
    push    rbp
    push    r12
    mov     r12, rdx
    movsxd  r9, esi
    xor     r8, r8
    xor     ecx, ecx
.sl:
    cmp     rcx, r9
    jge     .sld
    movsxd  rax, ecx
    movsxd  r10, dword [rdi + rax*4]
    movsxd  r11, dword [r12 + rax*4]
    mov     rbx, r10
    sub     rbx, r11
    mov     rax, rbx
    sar     rax, 63
    xor     rbx, rax
    sub     rbx, rax
    add     r8, rbx
    inc     rcx
    jmp     .sl
.sld:
    movsxd  rsi, dword [r12 + r9*4]
    mov     r10, 0x7fffffffffffffff
    xor     ecx, ecx
.ml:
    cmp     rcx, r9
    jge     .mld
    movsxd  rax, ecx
    movsxd  r11, dword [rdi + rax*4]
    movsxd  rbx, dword [r12 + rax*4]
    mov     rax, r11
    sub     rax, rbx
    mov     rdx, rax
    sar     rdx, 63
    xor     rax, rdx
    sub     rax, rdx
    mov     rdx, r11
    cmp     rdx, rbx
    jge     .m1
    mov     rdx, rbx
.m1:
    cmp     rdx, rsi
    jge     .m2
    mov     rdx, rsi
.m2:
    mov     rbp, r11
    cmp     rbp, rbx
    jle     .m3
    mov     rbp, rbx
.m3:
    cmp     rbp, rsi
    jle     .m4
    mov     rbp, rsi
.m4:
    sub     rdx, rbp
    sub     rdx, rax
    cmp     rdx, r10
    jge     .n
    mov     r10, rdx
.n:
    inc     rcx
    jmp     .ml
.mld:
    lea     rax, [r8 + 1]
    add     rax, r10
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

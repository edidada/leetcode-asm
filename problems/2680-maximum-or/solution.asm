; LeetCode 2680. Maximum OR
; long long maximumOr(int* nums, int numsSize, int k)
;
; 枚举被左移的元素：pre[i] | (nums[i] << k) | suf[i+1]，取最大。

section .bss
pre2680: resd 100005
suf2680: resd 100005

section .text
global maximumOr
maximumOr:
    push    rbx
    push    r12
    push    r13
    push    r14
    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, edx               ; k
    lea     r10, [rel pre2680]
    xor     eax, eax
    xor     ecx, ecx
.p:
    cmp     ecx, r12d
    jge     .pd
    movsxd  rdx, ecx
    mov     r8d, [rbx + rdx*4]
    or      eax, r8d
    mov     [r10 + rdx*4], eax
    inc     ecx
    jmp     .p
.pd:
    lea     r11, [rel suf2680]
    xor     eax, eax
    mov     ecx, r12d
    dec     ecx
.s:
    cmp     ecx, 0
    jl      .sd
    movsxd  rdx, ecx
    mov     r8d, [rbx + rdx*4]
    or      eax, r8d
    mov     [r11 + rdx*4], eax
    dec     ecx
    jmp     .s
.sd:
    xor     r14, r14                ; ans
    xor     r9d, r9d                ; i
.m:
    cmp     r9d, r12d
    jge     .md
    movsxd  rax, r9d
    mov     r8d, [rbx + rax*4]
    mov     r8, r8
    mov     ecx, r13d
    shl     r8, cl
    ; pre[i-1]（不含 i）
    test    rax, rax
    jz      .nopre
    lea     rdx, [rax - 1]
    mov     edx, [r10 + rdx*4]
    or      r8, rdx
.nopre:
    lea     rdx, [rax + 1]
    cmp     rdx, r12
    jge     .cmp
    mov     edx, [r11 + rdx*4]
    or      r8, rdx
.cmp:
    cmp     r8, r14
    jle     .nx
    mov     r14, r8
.nx:
    inc     r9d
    jmp     .m
.md:
    mov     rax, r14
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

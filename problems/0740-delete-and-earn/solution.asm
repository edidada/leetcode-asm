; LeetCode 740. Delete and Earn
; int deleteAndEarn(int *nums, int numsSize)
;
; 按值统计出现次数后转换为「不能取相邻值」的加权打家劫舍。

default rel

section .bss
cnt740: resd 10001

section .text

global deleteAndEarn
deleteAndEarn:
    push    rbx
    push    rbp
    push    r12
    push    r13
    mov     r12, rdi
    mov     r13d, esi
    xor     eax, eax
    xor     ecx, ecx
.m:
    cmp     ecx, r13d
    jge     .md
    mov     edx, [r12 + rcx*4]
    cmp     edx, eax
    jle     .n
    mov     eax, edx
.n:
    inc     ecx
    jmp     .m
.md:
    mov     ebp, eax
    lea     r8, [cnt740]
    xor     ecx, ecx
.z:
    cmp     ecx, 10001
    jge     .zd
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    jmp     .z
.zd:
    xor     ecx, ecx
.c:
    cmp     ecx, r13d
    jge     .cd
    mov     edx, [r12 + rcx*4]
    inc     dword [r8 + rdx*4]
    inc     ecx
    jmp     .c
.cd:
    xor     r9, r9
    xor     r10, r10
    mov     ecx, 1
.dp:
    cmp     ecx, ebp
    jg      .dpd
    mov     edx, [r8 + rcx*4]
    imul    rdx, rcx
    lea     r11, [r10 + rdx]
    cmp     r10, r9
    jge     .s1
    mov     r10, r9
.s1:
    mov     r9, r11
    inc     ecx
    jmp     .dp
.dpd:
    mov     rax, r9
    cmp     r10, rax
    jle     .r
    mov     rax, r10
.r:
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret


; LeetCode 260. Single Number III
; int *singleNumber(int *nums, int numsSize, int *returnSize)
; 全体异或得到两个孤立数的异或值，取最低有效位把数组分成两组再分别异或。
;
; System V AMD64 ABI

default rel

section .bss
align 4
sn_res:
    resd 2

section .text
global singleNumber
singleNumber:
    mov     r11, rdx
    xor     eax, eax
    xor     ecx, ecx
.xor_all:
    cmp     ecx, esi
    jge     .got_xor
    xor     eax, dword [rdi + rcx * 4]
    inc     ecx
    jmp     .xor_all
.got_xor:
    mov     edx, eax
    neg     edx
    and     edx, eax
    xor     r8d, r8d
    xor     r9d, r9d
    xor     ecx, ecx
.part:
    cmp     ecx, esi
    jge     .out
    mov     r10d, dword [rdi + rcx * 4]
    test    r10d, edx
    jz      .bucket_b
    xor     r8d, r10d
    jmp     .next
.bucket_b:
    xor     r9d, r10d
.next:
    inc     ecx
    jmp     .part
.out:
    lea     rax, [rel sn_res]
    mov     dword [rax], r8d
    mov     dword [rax + 4], r9d
    mov     dword [r11], 2
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

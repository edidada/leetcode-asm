; LeetCode 3727. Maximum Alternating Sum of Squares
; long long maximumAlternatingSum(int *nums, int numsSize)
; 按平方值从大到小分配：最大的 ceil(n/2) 个放正号位，其余放负号位，得到最大交替平方和。
;
; System V AMD64 ABI

default rel

section .bss
align 8
as_cnt:
    resd 40002

section .text
global maximumAlternatingSum
maximumAlternatingSum:
    lea     r8, [rel as_cnt]
    xor     ecx, ecx
.zero:
    cmp     ecx, 40002
    jge     .count
    mov     dword [r8 + rcx * 4], 0
    inc     ecx
    jmp     .zero
.count:
    xor     ecx, ecx
.cnt:
    cmp     ecx, esi
    jge     .scan_setup
    mov     eax, dword [rdi + rcx * 4]
    mov     edx, eax
    sar     edx, 31
    xor     eax, edx
    sub     eax, edx
    inc     dword [r8 + rax * 4]
    inc     ecx
    jmp     .cnt
.scan_setup:
    push    rbx
    push    rbp
    mov     r9d, esi
    inc     r9d
    shr     r9d, 1
    xor     r10, r10
    xor     rbx, rbx
    mov     ecx, 40001
.scan:
    cmp     ecx, 0
    jl      .done
    mov     eax, dword [r8 + rcx * 4]
    test    eax, eax
    jz      .scan_next
    mov     rdx, rcx
    imul    rdx, rdx
    cmp     r9d, eax
    jl      .split
    mov     rbp, rax
    imul    rbp, rdx
    add     r10, rbp
    sub     r9d, eax
    jmp     .scan_next
.split:
    test    r9d, r9d
    jz      .all_bottom
    mov     ebp, r9d
    imul    rbp, rdx
    add     r10, rbp
    mov     ebp, eax
    sub     ebp, r9d
    imul    rbp, rdx
    add     rbx, rbp
    xor     r9d, r9d
    jmp     .scan_next
.all_bottom:
    mov     rbp, rax
    imul    rbp, rdx
    add     rbx, rbp
.scan_next:
    dec     ecx
    jmp     .scan
.done:
    mov     rax, r10
    sub     rax, rbx
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

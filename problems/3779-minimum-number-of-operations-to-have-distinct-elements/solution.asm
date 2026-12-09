; LeetCode 3779. Minimum Number of Operations to Have Distinct Elements
; int minOperations(int *nums, int numsSize)
; 从右往左找「无重复后缀」的起点 s，每次操作删掉 3 个前缀元素，答案 = ceil(s / 3)。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .bss
align 4
dup_mark:   resd 100002
dup_stamp:  resd 1

section .text
global minOperations
minOperations:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, esi               ; n
    lea     r11, [rel dup_mark]
    mov     eax, dword [rel dup_stamp]
    inc     eax
    mov     dword [rel dup_stamp], eax
    mov     r9d, eax                ; 本次标记

    xor     r8d, r8d                ; 后缀起点 s
    mov     ecx, r12d
    dec     ecx
.scan:
    test    ecx, ecx
    js      .scan_done
    movsxd  rax, dword [rdi + rcx*4]
    cmp     dword [r11 + rax*4], r9d
    je      .dup
    mov     dword [r11 + rax*4], r9d
    dec     ecx
    jmp     .scan
.dup:
    lea     r8d, [rcx + 1]
.scan_done:
    lea     eax, [r8 + 2]
    xor     edx, edx
    mov     ecx, 3
    div     ecx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
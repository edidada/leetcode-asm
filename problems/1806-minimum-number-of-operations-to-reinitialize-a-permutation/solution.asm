; LeetCode 1806. Minimum Number of Operations to Reinitialize a Permutation
; int reinitializePermutation(int n)
; 从恒等排列开始，反复应用题目定义的置换，直到再次得到恒等排列。
;
; 置换规则: x 为偶数 -> x/2；x 为奇数 -> n/2 + (x-1)/2
; System V AMD64 ABI: edi = n, 返回值 eax

default rel

section .bss
align 4
reinitialize_cur:
    resd 1001
reinitialize_next:
    resd 1001

section .text
global reinitializePermutation
reinitializePermutation:
    cmp     edi, 1
    jle     .zero

    mov     r8d, edi                ; n
    lea     r9, [rel reinitialize_cur]
    lea     r10, [rel reinitialize_next]

    xor     ecx, ecx
.init:
    cmp     ecx, r8d
    jge     .start
    mov     dword [r9 + rcx*4], ecx
    inc     ecx
    jmp     .init

.start:
    xor     r11d, r11d              ; operations = 0

.step:
    xor     ecx, ecx                ; i = 0
.transform:
    cmp     ecx, r8d
    jge     .check
    mov     eax, dword [r9 + rcx*4]
    test    eax, 1
    jnz     .odd
    shr     eax, 1
    jmp     .store

.odd:
    mov     edx, r8d
    shr     edx, 1
    dec     eax
    shr     eax, 1
    add     eax, edx

.store:
    mov     dword [r10 + rcx*4], eax
    inc     ecx
    jmp     .transform

.check:
    inc     r11d
    xor     ecx, ecx
.check_loop:
    cmp     ecx, r8d
    jge     .done
    mov     eax, dword [r10 + rcx*4]
    cmp     eax, ecx
    jne     .copy_back
    inc     ecx
    jmp     .check_loop

.copy_back:
    xor     ecx, ecx
.copy_loop:
    cmp     ecx, r8d
    jge     .step
    mov     eax, dword [r10 + rcx*4]
    mov     dword [r9 + rcx*4], eax
    inc     ecx
    jmp     .copy_loop

.done:
    mov     eax, r11d
    ret

.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

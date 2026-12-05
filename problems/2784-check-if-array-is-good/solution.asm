; LeetCode 2784. Check if Array is Good
; bool isGood(int *nums, int numsSize)
; 长度为 n 的“好数组”应包含 1..n-1 各一次，且 n-1 出现两次。
; 用计数数组统计并校验。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax = 0/1

default rel

section .bss
good_count:
    resb 101

section .text
global isGood
isGood:
    cmp     esi, 1
    jle     .no                     ; 至少需要两个元素

    lea     r8, [rel good_count]
    xor     ecx, ecx
.zero:
    cmp     ecx, 101
    jge     .scan
    mov     byte [r8 + rcx], 0
    inc     ecx
    jmp     .zero

.scan:
    xor     ecx, ecx
.scan_loop:
    cmp     ecx, esi
    jge     .verify
    mov     eax, dword [rdi + rcx*4]
    cmp     eax, 1
    jl      .no
    lea     edx, [rsi - 1]
    cmp     eax, edx
    jg      .no                     ; 只允许 1..n-1
    inc     byte [r8 + rax]
    inc     ecx
    jmp     .scan_loop

.verify:
    lea     edx, [rsi - 1]          ; 最大值 n-1
    cmp     byte [r8 + rdx], 2
    jne     .no
    mov     ecx, 1
.verify_loop:
    cmp     ecx, edx
    jge     .yes
    cmp     byte [r8 + rcx], 1
    jne     .no
    inc     ecx
    jmp     .verify_loop

.yes:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

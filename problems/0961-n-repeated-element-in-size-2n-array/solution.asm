; LeetCode 961. N-Repeated Element in Size 2N Array
; int repeatedNTimes(int *nums, int numsSize)
; 用标记数组找第一个重复出现的值。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .bss
repeated_seen:
    resb 10000

section .text
global repeatedNTimes
repeatedNTimes:
    lea     r8, [rel repeated_seen]
    xor     eax, eax
.zero:
    mov     byte [r8 + rax], 0
    inc     eax
    cmp     eax, 10000
    jl      .zero

    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .not_found
    mov     eax, dword [rdi + rcx*4]
    cmp     byte [r8 + rax], 0
    jne     .found
    mov     byte [r8 + rax], 1
    inc     ecx
    jmp     .loop

.found:
    ret

.not_found:
    mov     eax, -1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

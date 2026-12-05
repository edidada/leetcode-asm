; LeetCode 3046. Split the Array
; bool isPossibleToSplit(int *nums, int numsSize)
; 要把数组分成两个互不相同的集合，任一数值在原数组中最多只能出现两次。
; 统计频次，一旦某值出现超过 2 次就返回 false。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax = 0/1

default rel

section .bss
align 4
split_counts:
    resd 101

section .text
global isPossibleToSplit
isPossibleToSplit:
    lea     r8, [rel split_counts]

    xor     eax, eax
.zero:
    cmp     eax, 101
    jge     .count
    mov     dword [r8 + rax*4], 0
    inc     eax
    jmp     .zero

.count:
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .ok
    mov     edx, dword [rdi + rcx*4]
    inc     dword [r8 + rdx*4]
    cmp     dword [r8 + rdx*4], 2
    jg      .no
    inc     ecx
    jmp     .loop

.ok:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

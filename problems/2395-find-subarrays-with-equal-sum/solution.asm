; LeetCode 2395. Find Subarrays With Equal Sum
; bool findSubarrays(int *nums, int numsSize)
; 枚举所有相邻元素之和，两两比较是否存在相等的一对。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax (0/1)

default rel

section .text
global findSubarrays
findSubarrays:
    lea     r8d, [rsi - 1]          ; 最后一个可用的起始下标 i = n - 2
    xor     ecx, ecx                ; i
.outer:
    lea     eax, [rcx + 1]
    cmp     eax, r8d
    jge     .false                  ; 没有第二个子数组可比
    mov     r9d, dword [rdi + rcx*4]
    add     r9d, dword [rdi + rcx*4 + 4]

    mov     edx, ecx
    inc     edx                     ; j = i + 1
.inner:
    cmp     edx, r8d
    jg      .o_next
    mov     r10d, dword [rdi + rdx*4]
    add     r10d, dword [rdi + rdx*4 + 4]
    cmp     r10d, r9d
    je      .true
    inc     edx
    jmp     .inner

.o_next:
    inc     ecx
    jmp     .outer

.true:
    mov     eax, 1
    ret

.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

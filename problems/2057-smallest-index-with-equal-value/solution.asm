; LeetCode 2057. Smallest Index With Equal Value
; int smallestEqual(int *nums, int numsSize)
; 从左往右找第一个满足 i % 10 == nums[i] 的下标，找不到返回 -1。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global smallestEqual
smallestEqual:
    xor     ecx, ecx

.loop:
    cmp     ecx, esi
    jge     .none
    mov     eax, ecx
    xor     edx, edx
    mov     r8d, 10
    div     r8d                     ; edx = i % 10
    cmp     edx, dword [rdi + rcx*4]
    je      .found
    inc     ecx
    jmp     .loop

.found:
    mov     eax, ecx
    ret
.none:
    mov     eax, -1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

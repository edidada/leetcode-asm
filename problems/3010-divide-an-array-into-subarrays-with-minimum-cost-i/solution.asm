; LeetCode 3010. Divide an Array Into Subarrays With Minimum Cost I
; int minimumCost(int *nums, int numsSize)
; 成本固定包含 nums[0]，再在 nums[1..] 中取最小的两个元素。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global minimumCost
minimumCost:
    mov     eax, dword [rdi]        ; nums[0]
    mov     r8d, 0x7fffffff         ; 最小值
    mov     r9d, 0x7fffffff         ; 次小值
    mov     ecx, 1
.loop:
    cmp     ecx, esi
    jge     .done
    mov     edx, dword [rdi + rcx*4]
    cmp     edx, r8d
    jge     .not_min1
    mov     r9d, r8d
    mov     r8d, edx
    jmp     .next
.not_min1:
    cmp     edx, r9d
    jge     .next
    mov     r9d, edx
.next:
    inc     ecx
    jmp     .loop
.done:
    add     eax, r8d
    add     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

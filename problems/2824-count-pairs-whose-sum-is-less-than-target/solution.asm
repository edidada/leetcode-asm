; LeetCode 2824. Count Pairs Whose Sum is Less than Target
; int countPairs(int *nums, int numsSize, int target)
; 枚举所有 i < j，统计 nums[i] + nums[j] < target 的数对数量。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = target

default rel

section .text
global countPairs
countPairs:
    mov     r10d, edx               ; target
    xor     r11d, r11d              ; 计数
    xor     ecx, ecx                ; i

.outer:
    cmp     ecx, esi
    jge     .done
    mov     r8d, dword [rdi + rcx*4]
    mov     edx, ecx
    inc     edx                     ; j = i + 1

.inner:
    cmp     edx, esi
    jge     .next_i
    mov     r9d, dword [rdi + rdx*4]
    mov     eax, r8d
    add     eax, r9d
    cmp     eax, r10d
    jge     .skip
    inc     r11d
.skip:
    inc     edx
    jmp     .inner

.next_i:
    inc     ecx
    jmp     .outer

.done:
    mov     eax, r11d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

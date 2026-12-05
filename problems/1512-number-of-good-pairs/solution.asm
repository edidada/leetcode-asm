; LeetCode 1512. Number of Good Pairs
; int numIdenticalPairs(int *nums, int numsSize)
; 枚举所有 i < j，统计 nums[i] == nums[j] 的数对。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global numIdenticalPairs
numIdenticalPairs:
    xor     eax, eax                ; count
    xor     ecx, ecx                ; i

.outer:
    cmp     ecx, esi
    jge     .done
    lea     edx, [rcx + 1]          ; j = i + 1
.inner:
    cmp     edx, esi
    jge     .next
    mov     r8d, dword [rdi + rcx*4]
    cmp     r8d, dword [rdi + rdx*4]
    jne     .j_next
    inc     eax
.j_next:
    inc     edx
    jmp     .inner
.next:
    inc     ecx
    jmp     .outer

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

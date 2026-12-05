; LeetCode 2859. Sum of Values at Indices With K Set Bits
; int sumIndicesWithKSetBits(int *nums, int numsSize, int k)
; 枚举每个下标，手动统计其二进制中 1 的个数，等于 k 时累加对应元素。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k

default rel

section .text
global sumIndicesWithKSetBits
sumIndicesWithKSetBits:
    xor     eax, eax                ; sum
    xor     ecx, ecx                ; index
.loop:
    cmp     ecx, esi
    jge     .done

    mov     r8d, ecx                ; 待统计的 index
    xor     r9d, r9d                ; popcount
.popcount:
    test    r8d, r8d
    jz      .pop_done
    mov     r10d, r8d
    and     r10d, 1
    add     r9d, r10d
    shr     r8d, 1
    jmp     .popcount
.pop_done:
    cmp     r9d, edx
    jne     .next
    add     eax, dword [rdi + rcx*4]
.next:
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

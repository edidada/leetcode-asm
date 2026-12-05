; LeetCode 3028. Ant on the Boundary
; int returnToBoundaryCount(int *nums, int numsSize)
; 维护位置前缀和，每当一次移动后位置等于 0，就说明蚂蚁回到了边界。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text
global returnToBoundaryCount
returnToBoundaryCount:
    xor     eax, eax                ; 返回边界的次数
    xor     ecx, ecx                ; 当前位置
    xor     edx, edx                ; 下标
.loop:
    cmp     edx, esi
    jge     .done
    add     ecx, dword [rdi + rdx*4]
    jne     .next
    inc     eax
.next:
    inc     edx
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

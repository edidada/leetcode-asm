; LeetCode 4120. Count Dominant Elements
; int countDominantElements(int *nums, int numsSize)
; 元素要 >= 相邻元素平均值，等价于 2*nums[i] >= 邻居和（只有一个邻居时直接比较）。
;
; System V AMD64 ABI: rdi = nums, esi = n

default rel

section .text
global countDominantElements
countDominantElements:
    mov     r8d, 1
    cmp     esi, 1
    jle     .singledone

    xor     r9d, r9d                ; 答案
    xor     ecx, ecx                ; i
.loop:
    cmp     ecx, esi
    jge     .done
    mov     eax, [rdi + rcx*4]
    test    ecx, ecx
    jz      .left
    lea     edx, [ecx + 1]
    cmp     edx, esi
    jge     .right
    ; 两个邻居：2*a >= left + right
    mov     edx, [rdi + rcx*4 - 4]
    add     edx, [rdi + rcx*4 + 4]
    imul    r8d, eax, 2
    cmp     r8d, edx
    jge     .inc
    jmp     .next
.left:
    ; 只有右邻居
    cmp     eax, [rdi + 4]
    jge     .inc
    jmp     .next
.right:
    ; 只有左邻居
    cmp     eax, [rdi + rcx*4 - 4]
    jge     .inc
    jmp     .next
.inc:
    inc     r9d
.next:
    inc     ecx
    jmp     .loop
.done:
    mov     eax, r9d
    ret
.singledone:
    mov     eax, 1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
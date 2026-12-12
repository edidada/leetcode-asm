; LeetCode 852. Peak Index in a Mountain Array
; int peakIndexInMountainArray(int *arr, int arrSize)
; 二分：只要 arr[mid] < arr[mid+1] 就说明峰在右侧。
;
; System V AMD64 ABI: rdi = arr, esi = arrSize

default rel

section .text
global peakIndexInMountainArray
peakIndexInMountainArray:
    xor     ecx, ecx                ; lo
    mov     edx, esi
    dec     edx                     ; hi
.loop:
    cmp     ecx, edx
    jge     .done
    mov     eax, ecx
    add     eax, edx
    shr     eax, 1                  ; mid
    movsxd  r8, eax
    mov     r9d, [rdi + r8*4]
    cmp     r9d, [rdi + r8*4 + 4]
    jge     .left
    lea     ecx, [rax + 1]
    jmp     .loop
.left:
    mov     edx, eax
    jmp     .loop
.done:
    mov     eax, ecx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
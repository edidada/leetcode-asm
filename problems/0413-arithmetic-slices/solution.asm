; LeetCode 413. Arithmetic Slices
; int numberOfArithmeticSlices(int *nums, int numsSize)
; cur 记录以当前位置结尾的等差子数组个数，累加即为答案。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global numberOfArithmeticSlices
numberOfArithmeticSlices:
    xor     eax, eax
    xor     ecx, ecx
    cmp     esi, 3
    jl      .done
    mov     edx, 2
.loop:
    cmp     edx, esi
    jge     .done
    mov     r8d, [rdi + rdx*4]
    sub     r8d, [rdi + rdx*4 - 4]
    mov     r9d, [rdi + rdx*4 - 4]
    sub     r9d, [rdi + rdx*4 - 8]
    cmp     r8d, r9d
    jne     .reset
    inc     ecx
    add     eax, ecx
    jmp     .next
.reset:
    xor     ecx, ecx
.next:
    inc     edx
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
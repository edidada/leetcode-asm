; LeetCode 3745. Maximize Expression of Three Elements
; int maximizeExpressionOfThree(int *nums, int numsSize)
; 找到最大的两个元素 a、b 和最小的元素 c，答案为 a + b - c。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global maximizeExpressionOfThree
maximizeExpressionOfThree:
    mov     r8d, 0x80000000         ; a = INT_MIN
    mov     r9d, 0x80000000         ; b = INT_MIN
    mov     r10d, 0x7fffffff        ; c = INT_MAX
    xor     ecx, ecx                ; i = 0

.loop:
    cmp     ecx, esi
    jge     .done
    mov     edx, dword [rdi + rcx*4]

    cmp     edx, r10d
    jge     .check_top
    mov     r10d, edx               ; 更新最小值

.check_top:
    cmp     edx, r8d
    jl      .check_second
    mov     r9d, r8d                ; b = old a
    mov     r8d, edx                ; a = x
    jmp     .next

.check_second:
    cmp     edx, r9d
    jle     .next
    mov     r9d, edx                ; b = x

.next:
    inc     ecx
    jmp     .loop

.done:
    mov     eax, r8d
    add     eax, r9d
    sub     eax, r10d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

; LeetCode 3880. Minimum Absolute Difference Between Two Values
; int minAbsoluteDifference(int *nums, int numsSize)
; 记录最近出现的 1 和 2 的下标，每遇到其中一个就与另一个的最近下标求距离并取最小。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text
global minAbsoluteDifference
minAbsoluteDifference:
    mov     r8d, -1                 ; 最近的 1
    mov     r9d, -1                 ; 最近的 2
    mov     r10d, 0x7fffffff        ; 最小距离
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .done
    mov     eax, [rdi + rcx*4]
    cmp     eax, 1
    je      .one
    cmp     eax, 2
    je      .two
    jmp     .next
.one:
    cmp     r9d, 0
    jl      .keep1
    mov     edx, ecx
    sub     edx, r9d
    cmp     edx, r10d
    jge     .keep1
    mov     r10d, edx
.keep1:
    mov     r8d, ecx
    jmp     .next
.two:
    cmp     r8d, 0
    jl      .keep2
    mov     edx, ecx
    sub     edx, r8d
    cmp     edx, r10d
    jge     .keep2
    mov     r10d, edx
.keep2:
    mov     r9d, ecx
.next:
    inc     ecx
    jmp     .loop
.done:
    cmp     r10d, 0x7fffffff
    jne     .out
    mov     r10d, -1
.out:
    mov     eax, r10d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
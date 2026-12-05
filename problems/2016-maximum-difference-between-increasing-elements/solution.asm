; LeetCode 2016. Maximum Difference Between Increasing Elements
; int maximumDifference(int *nums, int numsSize)
; 维护扫描到的最小值，用当前值减去它更新最大差值；不存在则返回 -1。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global maximumDifference
maximumDifference:
    mov     r8d, dword [rdi]        ; 目前最小值
    mov     eax, -1                 ; 最大差值
    mov     ecx, 1

.loop:
    cmp     ecx, esi
    jge     .done
    mov     edx, dword [rdi + rcx*4]
    cmp     edx, r8d
    jle     .new_min
    mov     r9d, edx
    sub     r9d, r8d
    cmp     r9d, eax
    jle     .next
    mov     eax, r9d
    jmp     .next

.new_min:
    mov     r8d, edx
.next:
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

; LeetCode 2104. Sum of Subarray Ranges
; long long subArrayRanges(int *nums, int numsSize)
; O(n^2) 枚举所有子数组，扩展时维护当前最小值和最大值。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text
global subArrayRanges
subArrayRanges:
    xor     eax, eax                ; total (64 位)
    xor     ecx, ecx                ; 起点 i
.outer:
    cmp     ecx, esi
    jge     .done
    mov     r8d, dword [rdi + rcx*4]  ; min
    mov     r9d, r8d                  ; max
    mov     edx, ecx                  ; 终点 j
.inner:
    cmp     edx, esi
    jge     .next_start
    mov     r10d, dword [rdi + rdx*4]
    cmp     r10d, r8d
    cmovl   r8d, r10d
    cmp     r10d, r9d
    cmovg   r9d, r10d
    mov     r11d, r9d
    sub     r11d, r8d
    movsxd  r11, r11d
    add     rax, r11
    inc     edx
    jmp     .inner
.next_start:
    inc     ecx
    jmp     .outer
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

; LeetCode 80. Remove Duplicates from Sorted Array II
; int removeDuplicates2(int *nums, int numsSize)
; 双指针，同一段数值最多保留两个。
;
; System V AMD64 ABI

default rel

section .text
global removeDuplicates2
removeDuplicates2:
    cmp     esi, 2
    jle     .all
    mov     r8d, 1
    mov     ecx, 2
    mov     r9d, 1
.loop:
    cmp     ecx, esi
    jge     .done
    mov     eax, dword [rdi + rcx * 4]
    mov     edx, ecx
    dec     edx
    cmp     eax, dword [rdi + rdx * 4]
    jne     .fresh
    cmp     r9d, 2
    jge     .skip
    inc     r9d
    jmp     .write
.fresh:
    mov     r9d, 1
.write:
    mov     dword [rdi + r8 * 4], eax
    inc     r8d
.skip:
    inc     ecx
    jmp     .loop
.done:
    mov     eax, r8d
    ret
.all:
    mov     eax, esi
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

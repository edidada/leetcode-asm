; LeetCode 287. Find the Duplicate Number
; int findDuplicate(int *nums, int numsSize)
; 把数组当作链表（i -> nums[i]）用 Floyd 判环，相遇后从头同步前进找到环入口。
;
; System V AMD64 ABI

default rel

section .text
global findDuplicate
findDuplicate:
    mov     eax, dword [rdi]
    mov     ecx, eax
.step:
    movsxd  rdx, eax
    mov     eax, dword [rdi + rdx * 4]
    movsxd  rdx, ecx
    mov     edx, dword [rdi + rdx * 4]
    movsxd  rcx, edx
    mov     ecx, dword [rdi + rcx * 4]
    cmp     eax, ecx
    jne     .step
    mov     r8d, dword [rdi]
.entry:
    cmp     r8d, eax
    je      .found
    movsxd  rdx, r8d
    mov     r8d, dword [rdi + rdx * 4]
    movsxd  rdx, eax
    mov     eax, dword [rdi + rdx * 4]
    jmp     .entry
.found:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

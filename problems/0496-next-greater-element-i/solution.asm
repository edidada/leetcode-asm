; LeetCode 496. Next Greater Element I
; int *nextGreaterElement(int *nums1, int nums1Size, int *nums2, int nums2Size,
;                         int *returnSize)
;
; 对 nums1 每个元素在 nums2 中定位后向右找第一个更大的数，找不到记 -1。

default rel

section .bss
res496: resd 4096

section .text

global nextGreaterElement
nextGreaterElement:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    mov     r14, rdx
    mov     r15d, ecx
    mov     r9, r8
    xor     ebx, ebx
.out:
    cmp     ebx, r13d
    jge     .done
    mov     eax, [r12 + rbx*4]
    xor     ecx, ecx
    mov     edx, -1
.find:
    cmp     ecx, r15d
    jge     .store
    cmp     dword [r14 + rcx*4], eax
    je      .found
    inc     ecx
    jmp     .find
.found:
    inc     ecx
.nx:
    cmp     ecx, r15d
    jge     .store
    mov     edi, [r14 + rcx*4]
    cmp     edi, eax
    jg      .set
    inc     ecx
    jmp     .nx
.set:
    mov     edx, edi
.store:
    lea     rdi, [res496]
    mov     [rdi + rbx*4], edx
    inc     ebx
    jmp     .out
.done:
    mov     [r9], r13d
    lea     rax, [res496]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

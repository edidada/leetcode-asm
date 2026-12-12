; LeetCode 2771. Longest Non-decreasing Subarray From Two Arrays
; int maxNonDecreasingLength(int* nums1, int nums1Size, int* nums2, int* nums2Size)
; 实际签名：int maxNonDecreasingLength(int* nums1, int nums1Size, int* nums2, int nums2Size)

section .bss
l1_2771: resd 1
l2_2771: resd 1
n1_2771: resd 1
n2_2771: resd 1
best2771: resd 1

section .text
global maxNonDecreasingLength
maxNonDecreasingLength:
    push    rbx
    push    r12
    push    r13
    mov     rbx, rdi
    mov     r12, rdx
    mov     r13d, esi
    mov     dword [rel l1_2771], 1
    mov     dword [rel l2_2771], 1
    mov     dword [rel best2771], 1
    mov     ecx, 1
.l:
    cmp     ecx, r13d
    jge     .ld
    movsxd  rdx, ecx
    mov     r8d, [rbx + rdx*4]      ; a
    mov     r9d, [r12 + rdx*4]      ; b
    mov     r10d, [rbx + rdx*4 - 4] ; p1
    mov     r11d, [r12 + rdx*4 - 4] ; p2
    ; n1
    mov     eax, 1
    cmp     r8d, r10d
    jl      .a1
    mov     esi, [rel l1_2771]
    inc     esi
    mov     eax, esi
.a1:
    mov     edi, 1
    cmp     r8d, r11d
    jl      .a2
    mov     esi, [rel l2_2771]
    inc     esi
    mov     edi, esi
.a2:
    cmp     edi, eax
    jle     .a3
    mov     eax, edi
.a3:
    mov     [rel n1_2771], eax
    ; n2
    mov     eax, 1
    cmp     r9d, r10d
    jl      .b1
    mov     esi, [rel l1_2771]
    inc     esi
    mov     eax, esi
.b1:
    mov     edi, 1
    cmp     r9d, r11d
    jl      .b2
    mov     esi, [rel l2_2771]
    inc     esi
    mov     edi, esi
.b2:
    cmp     edi, eax
    jle     .b3
    mov     eax, edi
.b3:
    mov     [rel n2_2771], eax
    ; 更新状态
    mov     esi, [rel n1_2771]
    mov     [rel l1_2771], esi
    mov     edi, [rel n2_2771]
    mov     [rel l2_2771], edi
    cmp     esi, edi
    jge     .b4
    mov     esi, edi
.b4:
    cmp     esi, [rel best2771]
    jle     .b5
    mov     [rel best2771], esi
.b5:
    inc     ecx
    jmp     .l
.ld:
    mov     eax, [rel best2771]
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

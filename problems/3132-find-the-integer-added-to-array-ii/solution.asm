; LeetCode 3132. Find the Integer Added to Array II
; int minimumAddedInteger(int *nums1, int nums1Size, int *nums2, int nums2Size)
; 两个数组排序。删除两个元素后，nums2[0] 只能与 nums1[0..2] 之一对应，
; 因此枚举 3 个候选 x = nums2[0] - nums1[i]，用双指针验证，
; 取最小的合法 x。
;
; System V AMD64 ABI: rdi = nums1, esi = n1, rdx = nums2, ecx = n2

default rel

section .text
global minimumAddedInteger
minimumAddedInteger:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi                ; nums1
    mov     r13d, esi               ; n1
    mov     r14, rdx                ; nums2
    mov     r15d, ecx               ; n2
    mov     rdi, r12
    mov     esi, r13d
    call    sort_ints
    mov     rdi, r14
    mov     esi, r15d
    call    sort_ints
    mov     ebx, 0x7fffffff         ; best
    mov     ebp, 2                  ; i = 2, 1, 0
.try:
    cmp     ebp, 0
    jl      .finish
    cmp     ebp, r13d
    jge     .try_next
    mov     r11d, dword [r14]
    sub     r11d, dword [r12 + rbp*4]   ; x = nums2[0] - nums1[i]
    xor     r8d, r8d                ; j: nums2 下标
    xor     r9d, r9d                ; k: nums1 下标
    xor     r10d, r10d              ; 已删除元素数
.check:
    cmp     r8d, r15d
    jge     .valid
    cmp     r9d, r13d
    jge     .invalid
    mov     eax, dword [r12 + r9*4]
    add     eax, r11d
    cmp     eax, dword [r14 + r8*4]
    jne     .skip
    inc     r8d
    inc     r9d
    jmp     .check
.skip:
    inc     r9d
    inc     r10d
    cmp     r10d, 2
    jle     .check
    jmp     .invalid
.valid:
    cmp     r11d, ebx
    jge     .try_next
    mov     ebx, r11d
    jmp     .try_next
.invalid:
.try_next:
    dec     ebp
    jmp     .try
.finish:
    mov     eax, ebx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; 插入排序，rdi = 数组，esi = 元素个数。
sort_ints:
    mov     ecx, 1
.outer:
    cmp     ecx, esi
    jge     .done
    mov     eax, dword [rdi + rcx*4]
    mov     edx, ecx
    dec     edx
.inner:
    cmp     edx, 0
    jl      .place
    cmp     dword [rdi + rdx*4], eax
    jle     .place
    mov     r8d, dword [rdi + rdx*4]
    mov     dword [rdi + rdx*4 + 4], r8d
    dec     edx
    jmp     .inner
.place:
    movsxd  rdx, edx                ; edx 可能为 -1，需符号扩展
    mov     dword [rdi + rdx*4 + 4], eax
    inc     ecx
    jmp     .outer
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

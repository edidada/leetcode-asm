; LeetCode 2215. Find the Difference of Two Arrays
; int **findDifference(int *nums1, int nums1Size, int *nums2, int nums2Size,
;                      int *returnSize, int **returnColumnSizes)
; 分别求"只出现在自己数组里"的不同值，各自去重后作为两行返回。
;
; System V AMD64 ABI:
;   rdi = nums1, esi = n1, rdx = nums2, ecx = n2, r8 = returnSize, r9 = returnColumnSizes

default rel

section .bss
align 8
fd_row0:    resd 10005
fd_row1:    resd 10005
fd_ptrs:    resq 2
fd_cols:    resd 2

section .text
global findDifference
findDifference:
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
    mov     rbp, r8                 ; returnSize
    mov     rbx, r9                 ; returnColumnSizes

    lea     rdi, [rel fd_row0]
    xor     r8d, r8d                ; 第一行长度
    xor     ecx, ecx
.one:
    cmp     ecx, r13d
    jge     .twoinit
    movsxd  rax, ecx
    mov     edx, [r12 + rax*4]
    xor     r9d, r9d
.one_dup:
    cmp     r9d, r8d
    jge     .one_in2
    movsxd  rax, r9d
    cmp     edx, [rdi + rax*4]
    je      .one_next
    inc     r9d
    jmp     .one_dup
.one_in2:
    xor     r9d, r9d
.one_in2loop:
    cmp     r9d, r15d
    jge     .one_add
    movsxd  rax, r9d
    cmp     edx, [r14 + rax*4]
    je      .one_next
    inc     r9d
    jmp     .one_in2loop
.one_add:
    movsxd  rax, r8d
    mov     [rdi + rax*4], edx
    inc     r8d
.one_next:
    inc     ecx
    jmp     .one

.twoinit:
    lea     rsi, [rel fd_row1]
    xor     r9d, r9d                ; 第二行长度
    xor     ecx, ecx
.two:
    cmp     ecx, r15d
    jge     .done
    movsxd  rax, ecx
    mov     edx, [r14 + rax*4]
    xor     r10d, r10d
.two_dup:
    cmp     r10d, r9d
    jge     .two_in1
    movsxd  rax, r10d
    cmp     edx, [rsi + rax*4]
    je      .two_next
    inc     r10d
    jmp     .two_dup
.two_in1:
    xor     r10d, r10d
.two_in1loop:
    cmp     r10d, r13d
    jge     .two_add
    movsxd  rax, r10d
    cmp     edx, [r12 + rax*4]
    je      .two_next
    inc     r10d
    jmp     .two_in1loop
.two_add:
    movsxd  rax, r9d
    mov     [rsi + rax*4], edx
    inc     r9d
.two_next:
    inc     ecx
    jmp     .two

.done:
    lea     rax, [rel fd_ptrs]
    mov     [rax], rdi
    mov     [rax + 8], rsi
    lea     r10, [rel fd_cols]
    mov     [r10], r8d
    mov     [r10 + 4], r9d
    mov     dword [rbp], 2
    mov     [rbx], r10
    lea     rax, [rel fd_ptrs]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
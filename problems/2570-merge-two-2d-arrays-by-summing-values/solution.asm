; LeetCode 2570. Merge Two 2D Arrays by Summing Values
; int **mergeArrays(int **nums1, int nums1Size, int *nums1ColSize,
;                   int **nums2, int nums2Size, int *nums2ColSize,
;                   int *returnSize, int **returnColumnSizes)
; 两个数组都按 id 升序，直接双指针归并：id 小的先输出，相等则值相加。
;
; System V AMD64 ABI: rdi = nums1, esi = n1, rdx = col1, rcx = nums2, r8d = n2, r9 = col2,
;                     [rsp+8] = returnSize, [rsp+16] = returnColumnSizes

default rel

%define RMAX 2000

section .bss
align 16
mg_rows: resd RMAX*2
mg_ptrs: resq RMAX
mg_cols: resd RMAX

section .text
global mergeArrays
mergeArrays:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums1
    mov     r13d, esi               ; n1
    mov     r14, rcx                ; nums2
    mov     r15d, r8d               ; n2
    mov     rbx, [rsp + 56]         ; returnSize
    mov     rbp, [rsp + 64]         ; returnColumnSizes

    xor     r8d, r8d                ; i
    xor     r9d, r9d                ; j
    xor     r10d, r10d              ; 输出个数

.merge:
    cmp     r8d, r13d
    jge     .tail2
    cmp     r9d, r15d
    jge     .tail1
    movsxd  rax, r8d
    mov     rdi, [r12 + rax*8]      ; nums1[i]
    movsxd  rax, r9d
    mov     rsi, [r14 + rax*8]      ; nums2[j]
    mov     eax, [rdi]              ; id1
    mov     ecx, [rsi]              ; id2
    cmp     eax, ecx
    jl      .t1
    jg      .t2
    mov     r11d, [rdi + 4]
    add     r11d, [rsi + 4]
    inc     r8d
    inc     r9d
    jmp     .emit
.t1:
    mov     r11d, [rdi + 4]
    inc     r8d
    jmp     .emit
.t2:
    mov     eax, ecx
    mov     r11d, [rsi + 4]
    inc     r9d
    jmp     .emit

.tail1:
    cmp     r8d, r13d
    jge     .done
    movsxd  rax, r8d
    mov     rdi, [r12 + rax*8]
    mov     eax, [rdi]
    mov     r11d, [rdi + 4]
    inc     r8d
    jmp     .emit
.tail2:
    cmp     r9d, r15d
    jge     .done
    movsxd  rax, r9d
    mov     rsi, [r14 + rax*8]
    mov     eax, [rsi]
    mov     r11d, [rsi + 4]
    inc     r9d

.emit:
    lea     rdi, [rel mg_rows]
    movsxd  rdx, r10d
    shl     rdx, 3
    add     rdi, rdx
    mov     [rdi], eax
    mov     [rdi + 4], r11d
    lea     rdx, [rel mg_ptrs]
    movsxd  rsi, r10d
    mov     [rdx + rsi*8], rdi
    lea     rdx, [rel mg_cols]
    mov     dword [rdx + rsi*4], 2
    inc     r10d
    jmp     .merge

.done:
    mov     [rbx], r10d
    lea     rax, [rel mg_cols]
    mov     [rbp], rax
    lea     rax, [rel mg_ptrs]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
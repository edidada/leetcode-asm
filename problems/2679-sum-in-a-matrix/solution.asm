; LeetCode 2679. Sum in a Matrix
; int matrixSum(int **nums, int numsSize, int *numsColSize)
; 每行升序排序后，每一列的最大值即为该列所有行中的最大值；求和。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = numsColSize

default rel

section .text
global matrixSum
matrixSum:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; 行数
    mov     r14, rdx                ; 列数数组
    mov     r15d, dword [r14]       ; 列数（矩形）

    ; 逐行排序
    xor     ebx, ebx
.sort_row:
    cmp     ebx, r13d
    jge     .sum_setup
    mov     rdi, qword [r12 + rbx*8]
    mov     esi, r15d
    call    ms_sort
    inc     ebx
    jmp     .sort_row

.sum_setup:
    xor     rbp, rbp                ; 总和（64 位）
    xor     ecx, ecx                ; 列
.col:
    cmp     ecx, r15d
    jge     .done
    mov     edx, 0x80000000         ; 列最大值
    xor     eax, eax                ; 行
.row:
    cmp     eax, r13d
    jge     .add_col
    mov     rdi, qword [r12 + rax*8]
    mov     esi, dword [rdi + rcx*4]
    cmp     esi, edx
    jle     .next_row
    mov     edx, esi
.next_row:
    inc     eax
    jmp     .row
.add_col:
    movsxd  rdx, edx
    add     rbp, rdx
    inc     ecx
    jmp     .col

.done:
    mov     rax, rbp
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; void ms_sort(int *a, int n) —— 升序堆排序
ms_sort:
    push    rbx
    push    r12
    push    r13
    push    r14
    sub     rsp, 8
    mov     rbx, rdi
    mov     r12d, esi

    mov     ecx, r12d
    shr     ecx, 1
    dec     ecx
.build:
    cmp     ecx, 0
    jl      .build_done
    mov     r14d, ecx
    mov     rdi, rbx
    mov     esi, ecx
    mov     edx, r12d
    call    ms_sift
    mov     ecx, r14d
    dec     ecx
    jmp     .build
.build_done:
    mov     r13d, r12d
    dec     r13d
.extract:
    cmp     r13d, 0
    jle     .done
    mov     eax, dword [rbx]
    mov     ecx, dword [rbx + r13*4]
    mov     dword [rbx], ecx
    mov     dword [rbx + r13*4], eax
    mov     rdi, rbx
    xor     esi, esi
    mov     edx, r13d
    call    ms_sift
    dec     r13d
    jmp     .extract
.done:
    add     rsp, 8
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; void ms_sift(int *a, int start, int end)
ms_sift:
    mov     eax, esi
    mov     r8d, dword [rdi + rax*4]
.loop:
    lea     ecx, [rax*2 + 1]
    cmp     ecx, edx
    jge     .place
    lea     r9d, [rcx + 1]
    cmp     r9d, edx
    jge     .no_right
    mov     r10d, dword [rdi + rcx*4]
    mov     r11d, dword [rdi + r9*4]
    cmp     r11d, r10d
    jle     .no_right
    mov     ecx, r9d
.no_right:
    mov     r9d, dword [rdi + rcx*4]
    cmp     r8d, r9d
    jge     .place
    mov     dword [rdi + rax*4], r9d
    mov     eax, ecx
    jmp     .loop
.place:
    mov     dword [rdi + rax*4], r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

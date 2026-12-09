; LeetCode 1200. Minimum Absolute Difference
; int **minimumAbsDifference(int *arr, int arrSize, int *returnSize, int **returnColumnSizes)
; 升序排序后最小差一定出现在相邻元素之间，再收集所有等于该差值的相邻对。
;
; System V AMD64 ABI: rdi = arr, esi = n, rdx = returnSize, rcx = returnColumnSizes

default rel

section .bss
align 8
md_data:    resd 10000
md_cols:    resd 5000
md_ptrs:    resq 5000

section .text
global minimumAbsDifference
minimumAbsDifference:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; arr
    mov     r13d, esi               ; n
    mov     r14, rdx                ; returnSize
    mov     r15, rcx                ; returnColumnSizes

    ; 插入排序（升序）
    mov     ecx, 1
.outer:
    cmp     ecx, r13d
    jge     .mindiff
    movsxd  rax, ecx
    mov     edx, [r12 + rax*4]
    mov     r8d, ecx
.shift:
    test    r8d, r8d
    jz      .place
    mov     eax, r8d
    dec     eax
    movsxd  r9, eax
    mov     r10d, [r12 + r9*4]
    cmp     r10d, edx
    jle     .place
    movsxd  r9, r8d
    mov     [r12 + r9*4], r10d
    dec     r8d
    jmp     .shift
.place:
    movsxd  r9, r8d
    mov     [r12 + r9*4], edx
    inc     ecx
    jmp     .outer

.mindiff:
    mov     ebx, 0x7fffffff         ; 最小差值
    mov     ecx, 1
.minloop:
    cmp     ecx, r13d
    jge     .build
    movsxd  rax, ecx
    mov     edx, [r12 + rax*4]
    dec     eax
    cdqe
    sub     edx, [r12 + rax*4]
    cmp     edx, ebx
    jge     .minnext
    mov     ebx, edx
.minnext:
    inc     ecx
    jmp     .minloop

.build:
    lea     r8, [rel md_data]
    lea     r9, [rel md_ptrs]
    lea     r10, [rel md_cols]
    xor     r11d, r11d              ; 结果个数
    mov     ecx, 1
.collect:
    cmp     ecx, r13d
    jge     .done
    movsxd  rax, ecx
    mov     edx, [r12 + rax*4]      ; 当前值
    dec     eax
    cdqe
    mov     ebp, [r12 + rax*4]      ; 前一个值
    mov     esi, edx
    sub     esi, ebp
    cmp     esi, ebx
    jne     .colnext
    movsxd  rax, r11d
    lea     rsi, [r8 + rax*8]
    mov     [rsi], ebp
    mov     [rsi + 4], edx
    mov     [r9 + rax*8], rsi
    mov     dword [r10 + rax*4], 2
    inc     r11d
.colnext:
    inc     ecx
    jmp     .collect

.done:
    mov     [r14], r11d
    mov     [r15], r10
    mov     rax, r9
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
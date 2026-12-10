; LeetCode 1237. Find Positive Integer Solution for a Given Equation
; int** findSolution(int (*customfunction)(int, int), int z,
;                    int* returnSize, int** returnColumnSizes)
;
; f 关于 x、y 均单调递增：x 从 1 递增，(x,y) 过大时把 y 减小。
; 每个 (x,y) 至多被检查一次，O(2000) 次调用。

extern malloc

section .text
global findSolution
findSolution:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     r12, rdi                  ; 函数指针
    mov     r15d, esi                 ; z
    mov     [rsp+24], rdx             ; returnSize
    mov     [rsp+32], rcx             ; returnColumnSizes

    mov     edi, 8000
    call    malloc wrt ..plt
    mov     rbx, rax                  ; 结果二维数组
    mov     edi, 4000
    call    malloc wrt ..plt
    mov     rbp, rax                  ; 每行列数数组
    mov     dword [rsp+16], 0         ; count

    mov     r13d, 1                   ; x
    mov     r14d, 1000                ; y
.l:
    cmp     r13d, 1000
    jg      .fin
    test    r14d, r14d
    jle     .fin
    mov     edi, r13d
    mov     esi, r14d
    call    r12
    cmp     eax, r15d
    je      .eq
    jl      .incx
    dec     r14d
    jmp     .l
.incx:
    inc     r13d
    jmp     .l
.eq:
    mov     edi, 8
    call    malloc wrt ..plt
    mov     [rax], r13d
    mov     [rax+4], r14d
    movsxd  rcx, dword [rsp+16]
    mov     [rbx + rcx*8], rax
    mov     dword [rbp + rcx*4], 2
    inc     dword [rsp+16]
    inc     r13d
    jmp     .l

.fin:
    mov     ecx, [rsp+16]
    mov     rax, [rsp+24]
    mov     [rax], ecx
    mov     rax, [rsp+32]
    mov     [rax], rbp
    mov     rax, rbx
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
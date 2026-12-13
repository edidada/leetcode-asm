; LeetCode 661. Image Smoother
; int **imageSmoother(int **img, int imgSize, int *imgColSize,
;                     int *returnSize, int **returnColumnSizes)
; 逐格取 3x3 邻域（越界裁剪）平均值向下取整，结果按行 malloc。
;
; 栈局部：i [rsp], j [rsp+8], 当前结果行 [rsp+16], ii 上界 [rsp+24]
; 寄存器：r12 img, r13d M, r14d N, r15 colsizes, rbx res, rbp returnSize

default rel

extern malloc

section .text
global imageSmoother
imageSmoother:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40
    mov     r12, rdi
    mov     r13d, esi
    mov     rbp, rcx                ; returnSize
    mov     r14d, [rdx]             ; N = imgColSize[0]
    mov     [rsp+32], r8            ; returnColumnSizes
    mov     dword [rsp], 0

    mov     edi, r13d
    shl     edi, 3
    call    malloc wrt ..plt
    mov     rbx, rax
    mov     edi, r13d
    shl     edi, 2
    call    malloc wrt ..plt
    mov     r15, rax
    mov     rcx, [rsp+32]
    mov     [rcx], r15

.iloop:
    mov     eax, [rsp]
    cmp     eax, r13d
    jge     .idone
    mov     edi, r14d
    shl     edi, 2
    call    malloc wrt ..plt
    mov     ecx, [rsp]
    mov     [rbx+rcx*8], rax
    mov     [rsp+16], rax
    mov     [r15+rcx*4], r14d
    mov     dword [rsp+8], 0

.jloop:
    mov     ecx, [rsp+8]
    cmp     ecx, r14d
    jge     .jdone
    xor     r8d, r8d
    xor     r9d, r9d
    mov     r10d, [rsp]
    dec     r10d
    jns     .a
    xor     r10d, r10d
.a:
    mov     eax, [rsp]
    inc     eax
    cmp     eax, r13d
    jl      .b
    mov     eax, r13d
    dec     eax
.b:
    mov     [rsp+24], eax
.iiloop:
    cmp     r10d, [rsp+24]
    jg      .iidone
    mov     r11d, ecx
    dec     r11d
    jns     .c
    xor     r11d, r11d
.c:
    mov     eax, ecx
    inc     eax
    cmp     eax, r14d
    jl      .d
    mov     eax, r14d
    dec     eax
.d:
.jjloop:
    cmp     r11d, eax
    jg      .jjdone
    mov     rdx, [r12+r10*8]
    mov     esi, [rdx+r11*4]
    add     r8d, esi
    inc     r9d
    inc     r11d
    jmp     .jjloop
.jjdone:
    inc     r10d
    jmp     .iiloop
.iidone:
    mov     eax, r8d
    xor     edx, edx
    div     r9d
    mov     rdx, [rsp+16]
    mov     [rdx+rcx*4], eax
    inc     ecx
    mov     [rsp+8], ecx
    jmp     .jloop
.jdone:
    inc     dword [rsp]
    jmp     .iloop

.idone:
    mov     eax, r13d
    mov     [rbp], eax
    mov     rax, rbx
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
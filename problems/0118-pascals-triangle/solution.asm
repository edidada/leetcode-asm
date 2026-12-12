; LeetCode 118. Pascal's Triangle
; int **generate(int numRows, int *returnSize, int **returnColumnSizes)

default rel

extern malloc

section .text

global generate
generate:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r14d, edi                ; numRows
    mov     r12, rsi                 ; returnSize
    mov     r13, rdx                 ; returnColumnSizes

    mov     edi, r14d
    shl     edi, 3
    call    malloc wrt ..plt
    mov     r15, rax                 ; rows array

    mov     edi, r14d
    shl     edi, 2
    call    malloc wrt ..plt
    mov     rbx, rax                 ; cols array

    xor     ebp, ebp
.rows:
    cmp     ebp, r14d
    jge     .done
    lea     edi, [ebp + 1]
    shl     edi, 2
    call    malloc wrt ..plt

    movsxd  rcx, ebp
    mov     [r15 + rcx*8], rax
    lea     edx, [ebp + 1]
    mov     [rbx + rcx*4], edx
    mov     dword [rax], 1
    mov     dword [rax + rcx*4], 1

    test    ebp, ebp
    jz      .row_done
    movsxd  r11, ebp
    mov     r11, [r15 + r11*8 - 8]   ; previous row
    mov     r8d, 1
.jl:
    cmp     r8d, ebp
    jge     .row_done
    movsxd  r9, r8d
    mov     edx, [r11 + r9*4]
    add     edx, [r11 + r9*4 - 4]
    mov     [rax + r9*4], edx
    inc     r8d
    jmp     .jl

.row_done:
    inc     ebp
    jmp     .rows

.done:
    mov     [r12], r14d
    mov     [r13], rbx
    mov     rax, r15

    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

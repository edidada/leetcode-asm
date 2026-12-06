; LeetCode 3537. Fill a Special Grid
; int **fillSpecialGrid(int N)
; 递归四象限填充：右上角放最小的一段，其后依次右中、左下、左上，每段长度为 (size/2)^2。
;
; System V AMD64 ABI

default rel

section .bss
align 16
fs_grid:
    resd 1024 * 1024
fs_rows:
    resq 1024

section .text
; rdi=buf  rsi=row  rdx=col  rcx=size  r8d=base  r9d=stride
fg_fill:
    cmp     ecx, 1
    jne     .rec
    mov     eax, esi
    imul    eax, r9d
    add     eax, edx
    mov     dword [rdi + rax * 4], r8d
    ret
.rec:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8
    mov     rbx, rdi
    mov     ebp, esi
    mov     r12d, edx
    mov     r13d, ecx
    mov     r14d, r8d
    mov     r15d, r9d
    shr     r13d, 1
    ; 右上角
    mov     rdi, rbx
    mov     esi, ebp
    mov     edx, r12d
    add     edx, r13d
    mov     ecx, r13d
    mov     r8d, r14d
    mov     r9d, r15d
    call    fg_fill
    ; 右下角
    mov     eax, r13d
    imul    eax, r13d
    mov     rdi, rbx
    mov     esi, ebp
    add     esi, r13d
    mov     edx, r12d
    add     edx, r13d
    mov     ecx, r13d
    mov     r8d, r14d
    add     r8d, eax
    mov     r9d, r15d
    call    fg_fill
    ; 左下角
    mov     eax, r13d
    imul    eax, r13d
    add     eax, eax
    mov     rdi, rbx
    mov     esi, ebp
    add     esi, r13d
    mov     edx, r12d
    mov     ecx, r13d
    mov     r8d, r14d
    add     r8d, eax
    mov     r9d, r15d
    call    fg_fill
    ; 左上角
    mov     eax, r13d
    imul    eax, r13d
    mov     edx, eax
    add     eax, edx
    add     eax, edx
    mov     rdi, rbx
    mov     esi, ebp
    mov     edx, r12d
    mov     ecx, r13d
    mov     r8d, r14d
    add     r8d, eax
    mov     r9d, r15d
    call    fg_fill
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

global fillSpecialGrid
fillSpecialGrid:
    push    rbx
    push    rbp
    push    r12
    push    r13
    sub     rsp, 8
    mov     ebp, edi
    mov     ecx, 1
.size:
    test    ebp, ebp
    jz      .size_done
    shl     ecx, 1
    dec     ebp
    jmp     .size
.size_done:
    mov     r13d, ecx
    lea     r12, [rel fs_grid]
    mov     rdi, r12
    xor     esi, esi
    xor     edx, edx
    mov     ecx, r13d
    xor     r8d, r8d
    mov     r9d, r13d
    call    fg_fill
    lea     rbx, [rel fs_rows]
    xor     eax, eax
.rows:
    cmp     eax, r13d
    jge     .rows_done
    mov     ecx, eax
    imul    ecx, r13d
    lea     rdx, [r12 + rcx * 4]
    mov     [rbx + rax * 8], rdx
    inc     eax
    jmp     .rows
.rows_done:
    mov     rax, rbx
    add     rsp, 8
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

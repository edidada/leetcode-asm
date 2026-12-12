; LeetCode 78. Subsets
; int **subsets(int *nums, int numsSize, int *returnSize, int **returnColumnSizes)

default rel

%define MAXN 10
%define MAXRES 1024

section .bss
align 8
sb_nums: resd MAXN
sb_buf:  resd MAXRES * MAXN
sb_out:  resq MAXRES
sb_cols: resd MAXRES

section .text

global subsets
subsets:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12, rdi
    mov     r13d, esi
    mov     r14, rdx
    mov     r15, rcx

    lea     rbx, [rel sb_nums]
    xor     ecx, ecx
.cp:
    cmp     ecx, r13d
    jge     .cp_done
    movsxd  rax, ecx
    mov     edx, [r12 + rax*4]
    mov     [rbx + rax*4], edx
    inc     ecx
    jmp     .cp
.cp_done:
    mov     ecx, r13d
    mov     eax, 1
    shl     eax, cl
    mov     r8d, eax
    xor     r9d, r9d
.mask:
    cmp     r9d, r8d
    jge     .done
    xor     r10d, r10d
    xor     r11d, r11d
.elem:
    cmp     r11d, r13d
    jge     .elem_done
    mov     ecx, r11d
    mov     eax, 1
    shl     eax, cl
    test    eax, r9d
    jz      .elem_next
    mov     eax, r9d
    imul    eax, eax, MAXN
    add     eax, r10d
    movsxd  rax, eax
    lea     rdx, [rel sb_buf]
    movsxd  rcx, r11d
    mov     esi, [rbx + rcx*4]
    mov     [rdx + rax*4], esi
    inc     r10d
.elem_next:
    inc     r11d
    jmp     .elem
.elem_done:
    mov     eax, r9d
    imul    eax, eax, MAXN
    movsxd  rax, eax
    lea     rdx, [rel sb_buf]
    lea     rdx, [rdx + rax*4]
    lea     rax, [rel sb_out]
    movsxd  rcx, r9d
    mov     [rax + rcx*8], rdx
    lea     rax, [rel sb_cols]
    mov     [rax + rcx*4], r10d
    inc     r9d
    jmp     .mask

.done:
    mov     ecx, r13d
    mov     eax, 1
    shl     eax, cl
    mov     [r14], eax
    lea     rax, [rel sb_cols]
    mov     [r15], rax
    lea     rax, [rel sb_out]

    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

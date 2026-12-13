; LeetCode 406. Queue Reconstruction by Height
; int **reconstructQueue(int **people, int peopleSize, int *peopleColSize,
;                        int *returnSize, int **returnColumnSizes)
;
; 每个元素打包成 64 位键 key = ((h 取反) << 32) | k，按无符号升序即「身高降序、k 升序」；
; 排序后依次把元素插入到第 k 个位置（按 8 字节整体搬移）。

default rel

extern malloc

section .bss
align 8
keys406: resq 2005

section .text

global reconstructQueue
reconstructQueue:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12, rdi
    mov     r13d, esi
    mov     r14, rcx
    mov     r15, r8
    lea     rbx, [rel keys406]

    xor     ecx, ecx
.k_build:
    cmp     ecx, r13d
    jge     .k_built
    movsxd  rdx, ecx
    mov     rax, [r12 + rdx*8]
    mov     r8d, [rax]
    mov     r9d, [rax + 4]
    mov     r10d, 0xffffffff
    sub     r10d, r8d
    shl     r10, 32
    mov     eax, r9d
    or      rax, r10
    mov     [rbx + rdx*8], rax
    inc     ecx
    jmp     .k_build
.k_built:
    mov     ebp, 1
.s_i:
    cmp     ebp, r13d
    jge     .s_done
    movsxd  rdx, ebp
    mov     r11, [rbx + rdx*8]
    mov     ecx, ebp
    dec     ecx
.s_j:
    cmp     ecx, 0
    jl      .s_place
    movsxd  rax, ecx
    mov     r8, [rbx + rax*8]
    cmp     r8, r11
    jbe     .s_place
    mov     [rbx + rax*8 + 8], r8
    dec     ecx
    jmp     .s_j
.s_place:
    movsxd  rax, ecx
    mov     [rbx + rax*8 + 8], r11
    inc     ebp
    jmp     .s_i
.s_done:
    mov     edi, r13d
    shl     edi, 3
    call    malloc wrt ..plt
    mov     rbx, rax
    mov     edi, r13d
    shl     edi, 3
    call    malloc wrt ..plt
    mov     rbp, rax
    mov     edi, r13d
    shl     edi, 2
    call    malloc wrt ..plt
    mov     [r15], rax
    mov     [r14], r13d
    lea     r8, [rel keys406]
    xor     ecx, ecx
.p_loop:
    cmp     ecx, r13d
    jge     .p_done
    movsxd  rdx, ecx
    mov     r9, [r8 + rdx*8]
    mov     r10d, r9d
    mov     r11, r9
    shr     r11, 32
    not     r11d
    mov     eax, r10d
    shl     rax, 32
    or      rax, r11
    mov     r11, rax
    mov     eax, ecx
.p_shift:
    cmp     eax, r10d
    jle     .p_ins
    movsxd  rdx, eax
    mov     r9, [rbx + rdx*8 - 8]
    mov     [rbx + rdx*8], r9
    dec     eax
    jmp     .p_shift
.p_ins:
    movsxd  rdx, eax
    mov     [rbx + rdx*8], r11
    inc     ecx
    jmp     .p_loop
.p_done:
    mov     r8, [r15]
    xor     ecx, ecx
.p_ptr:
    cmp     ecx, r13d
    jge     .p_ptr_done
    movsxd  rdx, ecx
    lea     rax, [rbx + rdx*8]
    mov     [rbp + rdx*8], rax
    mov     dword [r8 + rdx*4], 2
    inc     ecx
    jmp     .p_ptr
.p_ptr_done:
    mov     rax, rbp
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
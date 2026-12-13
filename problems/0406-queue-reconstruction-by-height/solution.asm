; LeetCode 406. Queue Reconstruction by Height
; int **reconstructQueue(int **people, int peopleSize, int *peopleColSize,
;                        int *returnSize, int **returnColumnSizes)
;
; 按身高降序、同高按 k 升序排序，再依次把每个人插入到位置 k。

default rel

extern malloc

section .bss
align 4
ord406:  resd 2005
rh406:   resd 2005
rk406:   resd 2005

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
    lea     rbx, [rel ord406]

    xor     ecx, ecx
.init:
    cmp     ecx, r13d
    jge     .init_done
    mov     [rbx + rcx*4], ecx
    inc     ecx
    jmp     .init
.init_done:
    mov     ebp, 1
.sort_i:
    cmp     ebp, r13d
    jge     .sort_done
    mov     r11d, [rbx + rbp*4]
    movsxd  rax, r11d
    mov     r8, [r12 + rax*8]
    mov     r9d, [r8]
    mov     r10d, [r8 + 4]
    mov     ecx, ebp
    dec     ecx
.sort_j:
    cmp     ecx, 0
    jl      .sort_place
    movsxd  rax, dword [rbx + rcx*4]
    mov     rax, [r12 + rax*8]
    mov     edx, [rax]
    cmp     edx, r9d
    jg      .sort_shift
    jl      .sort_place
    mov     edx, [rax + 4]
    cmp     edx, r10d
    jle     .sort_place
.sort_shift:
    mov     eax, [rbx + rcx*4]
    mov     [rbx + rcx*4 + 4], eax
    dec     ecx
    jmp     .sort_j
.sort_place:
    mov     [rbx + rcx*4 + 4], r11d
    inc     ebp
    jmp     .sort_i
.sort_done:
    lea     r8, [rel rh406]
    lea     r9, [rel rk406]
    xor     ebp, ebp
.ins:
    cmp     ebp, r13d
    jge     .ins_done
    movsxd  rax, dword [rbx + rbp*4]
    mov     rdx, [r12 + rax*8]
    mov     r10d, [rdx]
    mov     r11d, [rdx + 4]
    mov     ecx, ebp
.shift:
    cmp     ecx, r11d
    jle     .place
    mov     eax, [r8 + rcx*4 - 4]
    mov     [r8 + rcx*4], eax
    mov     eax, [r9 + rcx*4 - 4]
    mov     [r9 + rcx*4], eax
    dec     ecx
    jmp     .shift
.place:
    mov     [r8 + rcx*4], r10d
    mov     [r9 + rcx*4], r11d
    inc     ebp
    jmp     .ins
.ins_done:
    mov     edi, r13d
    shl     edi, 3
    call    malloc wrt ..plt
    mov     rbx, rax
    mov     edi, r13d
    shl     edi, 2
    call    malloc wrt ..plt
    mov     [r15], rax
    mov     [r14], r13d
    xor     ebp, ebp
.out:
    cmp     ebp, r13d
    jge     .out_done
    mov     edi, 8
    call    malloc wrt ..plt
    movsxd  rcx, ebp
    mov     [rbx + rcx*8], rax
    mov     edx, [r8 + rcx*4]
    mov     [rax], edx
    mov     edx, [r9 + rcx*4]
    mov     [rax + 4], edx
    mov     rdx, [r15]
    mov     dword [rdx + rcx*4], 2
    inc     ebp
    jmp     .out
.out_done:
    mov     rax, rbx
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
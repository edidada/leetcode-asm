; LeetCode 3732. Maximum Product of Three Elements After One Replacement
; long long maxProduct(int* nums, int numsSize)
;
default rel

section .bss
align 4
cp2:    resd 100005
pos2:   resd 8

section .text
global maxProduct
maxProduct:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 32
    mov     r12d, esi
    lea     rbx, [rel cp2]
    xor     ecx, ecx
.cp:
    cmp     ecx, r12d
    jge     .cpd
    movsxd  rax, ecx
    mov     edx, [rdi + rax*4]
    mov     [rbx + rax*4], edx
    inc     ecx
    jmp     .cp
.cpd:
    mov     rdi, rbx
    mov     esi, r12d
    call    sort_i32
    lea     r13, [rel pos2]
    cmp     r12d, 6
    jge     .six
    xor     ecx, ecx
.all:
    cmp     ecx, r12d
    jge     .alld
    movsxd  rax, ecx
    mov     [r13 + rax*4], ecx
    inc     ecx
    jmp     .all
.alld:
    mov     r14d, r12d
    jmp     .posd
.six:
    mov     dword [r13], 0
    mov     dword [r13 + 4], 1
    mov     dword [r13 + 8], 2
    mov     eax, r12d
    sub     eax, 3
    mov     [r13 + 12], eax
    inc     eax
    mov     [r13 + 16], eax
    inc     eax
    mov     [r13 + 20], eax
    mov     r14d, 6
.posd:
    mov     r15, 0x8000000000000000
    xor     r8d, r8d
.t1:
    cmp     r8d, r14d
    jge     .t1d
    lea     eax, [r8d + 1]
    mov     r9d, eax
.t2:
    cmp     r9d, r14d
    jge     .t1n
    lea     eax, [r9d + 1]
    mov     r10d, eax
.t3:
    cmp     r10d, r14d
    jge     .t2n
    movsxd  rax, r8d
    movsxd  rax, dword [r13 + rax*4]
    movsxd  rax, dword [rbx + rax*4]
    movsxd  rcx, r9d
    movsxd  rcx, dword [r13 + rcx*4]
    movsxd  rcx, dword [rbx + rcx*4]
    imul    rax, rcx
    movsxd  rcx, r10d
    movsxd  rcx, dword [r13 + rcx*4]
    movsxd  rcx, dword [rbx + rcx*4]
    imul    rax, rcx
    cmp     rax, r15
    jle     .t3n
    mov     r15, rax
.t3n:
    inc     r10d
    jmp     .t3
.t2n:
    inc     r9d
    jmp     .t2
.t1n:
    inc     r8d
    jmp     .t1
.t1d:
    mov     r11, 0x8000000000000000
    mov     rbp, 0x7fffffffffffffff
    xor     r8d, r8d
.p1:
    cmp     r8d, r14d
    jge     .p1d
    lea     eax, [r8d + 1]
    mov     r9d, eax
.p2:
    cmp     r9d, r14d
    jge     .p1n
    movsxd  rax, r8d
    movsxd  rax, dword [r13 + rax*4]
    movsxd  rax, dword [rbx + rax*4]
    movsxd  rcx, r9d
    movsxd  rcx, dword [r13 + rcx*4]
    movsxd  rcx, dword [rbx + rcx*4]
    imul    rax, rcx
    cmp     rax, r11
    jle     .pa
    mov     r11, rax
.pa:
    cmp     rax, rbp
    jge     .pb
    mov     rbp, rax
.pb:
    inc     r9d
    jmp     .p2
.p1n:
    inc     r8d
    jmp     .p1
.p1d:
    mov     rax, r11
    imul    rax, rax, 100000
    cmp     rax, r15
    jle     .c2
    mov     r15, rax
.c2:
    mov     rax, rbp
    imul    rax, rax, 100000
    neg     rax
    cmp     rax, r15
    jle     .fin
    mov     r15, rax
.fin:
    mov     rax, r15
    add     rsp, 32
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; ---- 内部排序：int32 升序（堆排序），rdi = 数组，esi = 长度 ----
sort_i32:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, r12d
    sar     r13d, 1
.build:
    dec     r13d
    js      .bd
    mov     r14d, r13d
    mov     r15d, r12d
    call    .sift
    jmp     .build
.bd:
    mov     r13d, r12d
    dec     r13d
.sort:
    cmp     r13d, 0
    jle     .done
    movsxd  rax, r13d
    mov     ecx, [rbx]
    mov     edx, [rbx + rax*4]
    mov     [rbx], edx
    mov     [rbx + rax*4], ecx
    mov     r14d, 0
    mov     r15d, r13d
    call    .sift
    dec     r13d
    jmp     .sort
.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret
.sift:
    mov     eax, r14d
    add     eax, eax
    inc     eax
    cmp     eax, r15d
    jge     .sret
    mov     r8d, eax
    lea     ecx, [rax + 1]
    cmp     ecx, r15d
    jge     .noc
    movsxd  rdx, eax
    mov     r9d, [rbx + rdx*4]
    movsxd  rdx, ecx
    mov     r10d, [rbx + rdx*4]
    cmp     r10d, r9d
    jle     .noc
    mov     r8d, ecx
.noc:
    movsxd  rdx, r14d
    mov     r9d, [rbx + rdx*4]
    movsxd  rdx, r8d
    mov     r10d, [rbx + rdx*4]
    cmp     r10d, r9d
    jle     .sret
    movsxd  rdx, r14d
    mov     ecx, [rbx + rdx*4]
    mov     [rbx + rdx*4], r10d
    movsxd  rdx, r8d
    mov     [rbx + rdx*4], ecx
    mov     r14d, r8d
    jmp     .sift
.sret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

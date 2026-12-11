; LeetCode 2895. Minimum Processing Time
; int minProcessingTime(int* processorTime, int processorTimeSize, int* tasks, int tasksSize)
;
default rel

section .bss
align 4
p9a:    resd 64
t9a:    resd 8192

section .text
global minProcessingTime
minProcessingTime:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdx                ; tasks
    mov     r12d, esi               ; pSize
    mov     r13d, ecx               ; tasksSize
    lea     r14, [rel p9a]
    xor     ecx, ecx
.c1:
    cmp     ecx, r12d
    jge     .c1d
    movsxd  rax, ecx
    mov     edx, [rdi + rax*4]
    mov     [r14 + rax*4], edx
    inc     ecx
    jmp     .c1
.c1d:
    lea     r15, [rel t9a]
    xor     ecx, ecx
.c2:
    cmp     ecx, r13d
    jge     .c2d
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]
    mov     [r15 + rax*4], edx
    inc     ecx
    jmp     .c2
.c2d:
    lea     rdi, [rel p9a]
    mov     esi, r12d
    call    sort_i32
    lea     rdi, [rel t9a]
    mov     esi, r13d
    call    sort_i32
    xor     eax, eax                ; best
    xor     ecx, ecx
.l:
    cmp     ecx, r12d
    jge     .ld
    movsxd  rdx, ecx
    mov     r8d, [r14 + rdx*4]
    mov     r9d, ecx
    shl     r9d, 2
    mov     r10d, r13d
    dec     r10d
    sub     r10d, r9d
    movsxd  r10, r10d
    add     r8d, [r15 + r10*4]
    cmp     r8d, eax
    jle     .nx
    mov     eax, r8d
.nx:
    inc     ecx
    jmp     .l
.ld:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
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

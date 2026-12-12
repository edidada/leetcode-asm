; LeetCode 3727. Maximum Alternating Sum of Squares
; long long maxAlternatingSum(int* nums, int numsSize)
;
default rel

section .bss
align 8
sq7:    resq 100005

section .text
global maxAlternatingSum
maxAlternatingSum:
    push    rbx
    push    r12
    push    r13
    push    r14
    lea     rbx, [rel sq7]
    mov     r12d, esi
    xor     ecx, ecx
.cp:
    cmp     ecx, r12d
    jge     .cpd
    movsxd  rax, ecx
    movsxd  rdx, dword [rdi + rax*4]
    imul    rdx, rdx
    mov     [rbx + rax*8], rdx
    inc     ecx
    jmp     .cp
.cpd:
    mov     rdi, rbx
    mov     esi, r12d
    call    sort_u64
    mov     eax, r12d
    inc     eax
    shr     eax, 1
    mov     r13d, eax
    mov     ecx, r12d
    sub     ecx, r13d
    xor     r14, r14
    xor     edx, edx
.sum:
    cmp     edx, ecx
    jge     .sumd
    movsxd  rax, edx
    sub     r14, [rbx + rax*8]
    inc     edx
    jmp     .sum
.sumd:
    cmp     edx, r12d
    jge     .fin
    movsxd  rax, edx
    add     r14, [rbx + rax*8]
    inc     edx
    jmp     .sumd
.fin:
    mov     rax, r14
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; ---- 内部排序：uint64 升序（堆排序），rdi = 数组，esi = 长度 ----
sort_u64:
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
    mov     rcx, [rbx]
    mov     rdx, [rbx + rax*8]
    mov     [rbx], rdx
    mov     [rbx + rax*8], rcx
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
    mov     r9, [rbx + rdx*8]
    movsxd  rdx, ecx
    mov     r10, [rbx + rdx*8]
    cmp     r10, r9
    jbe     .noc
    mov     r8d, ecx
.noc:
    movsxd  rdx, r14d
    mov     r9, [rbx + rdx*8]
    movsxd  rdx, r8d
    mov     r10, [rbx + rdx*8]
    cmp     r10, r9
    jbe     .sret
    movsxd  rdx, r14d
    mov     rcx, [rbx + rdx*8]
    mov     [rbx + rdx*8], r10
    movsxd  rdx, r8d
    mov     [rbx + rdx*8], rcx
    mov     r14d, r8d
    jmp     .sift
.sret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

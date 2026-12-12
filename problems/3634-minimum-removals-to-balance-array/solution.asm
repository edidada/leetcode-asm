; LeetCode 3634. Minimum Removals to Balance Array
; int minRemoval(int* nums, int numsSize, int k)
;
default rel

section .bss
align 4
rb_v:   resd 100005

section .text
global minRemoval
minRemoval:
    push    rbx
    push    r12
    push    r13
    lea     rbx, [rel rb_v]
    mov     r12d, esi
    mov     r13d, edx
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
    xor     r8d, r8d
    xor     r9d, r9d
    xor     ecx, ecx
.l:
    cmp     ecx, r12d
    jge     .ld
    movsxd  rdx, ecx
    movsxd  rax, dword [rbx + rdx*4]
    mov     r10, rax
.w:
    movsxd  rdx, r8d
    movsxd  r11, dword [rbx + rdx*4]
    movsxd  rdx, r13d
    imul    r11, rdx
    cmp     r10, r11
    jle     .wd
    inc     r8d
    jmp     .w
.wd:
    mov     eax, ecx
    sub     eax, r8d
    inc     eax
    cmp     eax, r9d
    jle     .n
    mov     r9d, eax
.n:
    inc     ecx
    jmp     .l
.ld:
    mov     eax, r12d
    sub     eax, r9d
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

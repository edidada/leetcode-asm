; LeetCode 2731. Movement of Robots
; int sumDistance(int* nums, int numsSize, char* s, int d)
;
; 相撞等价于互相穿过：位置为 nums[i] ± d。排序后 Σ (2i + 1 - n) * pos[i]，取模 1e9+7。

section .bss
p2731: resd 100005

section .text
global sumDistance
sumDistance:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdi
    mov     r12d, esi
    mov     r13, rdx                ; s
    mov     r14d, ecx               ; d
    lea     r15, [rel p2731]
    xor     ecx, ecx
.cp:
    cmp     ecx, r12d
    jge     .cpd
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]
    cmp     byte [r13 + rax], 82    ; 'R'
    jne     .left
    add     edx, r14d
    jmp     .put
.left:
    sub     edx, r14d
.put:
    mov     [r15 + rax*4], edx
    inc     ecx
    jmp     .cp
.cpd:
    mov     rdi, r15
    mov     esi, r12d
    call    sort_i32
    mov     r8, 1000000007
    xor     r9, r9                  ; ans
    xor     ecx, ecx
.sm:
    cmp     ecx, r12d
    jge     .smd
    mov     eax, ecx
    add     eax, eax
    inc     eax
    sub     eax, r12d
    movsxd  rax, eax
    movsxd  rdx, ecx
    mov     r10d, [r15 + rdx*4]
    movsxd  r10, r10d
    imul    rax, r10
    cqo
    idiv    r8
    add     r9, rdx
    mov     rax, r9
    cqo
    idiv    r8
    mov     r9, rdx
    inc     ecx
    jmp     .sm
.smd:
    test    r9, r9
    jge     .pos
    add     r9, r8
.pos:
    mov     eax, r9d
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

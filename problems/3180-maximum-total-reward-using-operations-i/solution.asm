; LeetCode 3180. Maximum Total Reward Using Operations I
; int maxTotalReward(int* rewardValues, int rewardValuesSize)
;
default rel

section .bss
align 4
rv_v:   resd 2005
rv_r:   resb 4005

section .text
global maxTotalReward
maxTotalReward:
    push    rbx
    push    r12
    push    r13
    lea     rbx, [rel rv_v]
    mov     r12d, esi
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
    lea     r13, [rel rv_r]
    mov     rdi, r13
    mov     ecx, 4005
    xor     eax, eax
    rep stosb
    mov     byte [r13], 1
    xor     r8d, r8d
.vl:
    cmp     r8d, r12d
    jge     .vd
    movsxd  rax, r8d
    mov     r9d, [rbx + rax*4]
    xor     ecx, ecx
.sl:
    cmp     ecx, r9d
    jge     .sd
    movsxd  rax, ecx
    cmp     byte [r13 + rax], 0
    je      .sn
    lea     edx, [ecx + r9d]
    movsxd  rdx, edx
    mov     byte [r13 + rdx], 1
.sn:
    inc     ecx
    jmp     .sl
.sd:
    inc     r8d
    jmp     .vl
.vd:
    mov     ecx, 4004
.fd:
    cmp     ecx, 0
    jl      .fdend
    movsxd  rax, ecx
    cmp     byte [r13 + rax], 0
    jne     .fdend
    dec     ecx
    jmp     .fd
.fdend:
    mov     eax, ecx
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

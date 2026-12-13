; 798. Smallest Rotation with Highest Score
; int bestRotation(int *nums, int numsSize)
; 差分数组：元素 j 贡献的旋转编号是两段区间，前缀和求每个 K 的得分，取第一个最大值。
default rel
section .bss
align 32
brd798: resd 100004
section .text
global bestRotation
bestRotation:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    movsxd  r13, esi
    lea     rbx, [rel brd798]
    lea     rcx, [r13 + 1]
    xor     eax, eax
.z:
    mov     [rbx + rcx*4 - 4], eax
    dec     rcx
    jnz     .z
    xor     r8d, r8d
.loop:
    cmp     r8, r13
    jge     .done
    movsxd  rax, r8d
    movsxd  r9, dword [r12 + rax*4]
    cmp     r8, r9
    jl      .second
    add     dword [rbx], 1
    mov     rcx, r8
    sub     rcx, r9
    inc     ecx
    movsxd  rcx, ecx
    dec     dword [rbx + rcx*4]
.second:
    lea     rcx, [r8 + 1]
    cmp     rcx, r13
    jge     .next
    mov     rdx, r13
    add     rdx, r8
    sub     rdx, r9
    lea     rax, [r13 - 1]
    cmp     rdx, rax
    jle     .r
    mov     rdx, rax
.r:
    cmp     rcx, rdx
    jg      .next
    add     dword [rbx + rcx*4], 1
    lea     rax, [rdx + 1]
    dec     dword [rbx + rax*4]
.next:
    inc     r8
    jmp     .loop
.done:
    xor     ecx, ecx
    xor     eax, eax
    xor     r9d, r9d
    mov     r10d, -1
.ps:
    cmp     rcx, r13
    jge     .ret
    add     eax, dword [rbx + rcx*4]
    cmp     eax, r10d
    jle     .psn
    mov     r10d, eax
    mov     r9d, ecx
.psn:
    inc     rcx
    jmp     .ps
.ret:
    mov     eax, r9d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
section .note.GNU-stack noalloc noexec nowrite progbits
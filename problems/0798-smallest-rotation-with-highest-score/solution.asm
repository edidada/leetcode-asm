; 798. Smallest Rotation with Highest Score
; int bestRotation(int *nums, int numsSize)
; 差分数组：元素 j 贡献的旋转编号是两段区间，前缀和求每个 K 的得分，取第一个最大值。
default rel
section .bss
align 32
df798: resd 100002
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
    mov     r13d, esi
    lea     rbx, [rel df798]
    mov     ecx, r13d
    inc     ecx
    xor     eax, eax
.z:
    mov     [rbx + rcx*4 - 4], eax
    dec     ecx
    jnz     .z
    xor     r8d, r8d
.wl:
    cmp     r8d, r13d
    jge     .wld
    movsxd  rax, r8d
    mov     r9d, [r12 + rax*4]
    cmp     r8d, r9d
    jl      .second
    mov     eax, r8d
    sub     eax, r9d
    mov     dword [rbx], 1
    inc     eax
    movsxd  rax, eax
    mov     dword [rbx + rax*4], -1
.second:
    mov     eax, r8d
    inc     eax
    cmp     eax, r13d
    jge     .next
    mov     ecx, r13d
    add     ecx, r8d
    sub     ecx, r9d
    mov     edx, r13d
    dec     edx
    cmp     ecx, edx
    jle     .r2
    mov     ecx, edx
.r2:
    movsxd  rax, eax
    mov     dword [rbx + rax*4], 1
    mov     eax, ecx
    inc     eax
    movsxd  rax, eax
    mov     dword [rbx + rax*4], -1
.next:
    inc     r8d
    jmp     .wl
.wld:
    xor     ecx, ecx
    xor     eax, eax
    xor     r9d, r9d
    mov     r10d, -1
.ps:
    cmp     ecx, r13d
    jge     .psd
    movsxd  rdx, ecx
    add     eax, [rbx + rdx*4]
    cmp     eax, r10d
    jle     .psn
    mov     r10d, eax
    mov     r9d, ecx
.psn:
    inc     ecx
    jmp     .ps
.psd:
    mov     eax, r9d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
section .note.GNU-stack noalloc noexec nowrite progbits
; 887. Super Egg Drop
; int superEggDrop(int k, int n)
; dp[e] = 用 e 个蛋、当前次数能确定的楼层数；每加一次 dp[e] += dp[e-1] + 1，直到 dp[k] >= n。
default rel
section .bss
align 32
dp887: resd 128
section .text
global superEggDrop
superEggDrop:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12d, edi
    mov     r13d, esi
    lea     rbx, [rel dp887]
    mov     ecx, r12d
    inc     ecx
    xor     eax, eax
.z:
    mov     [rbx + rcx*4 - 4], eax
    dec     ecx
    jnz     .z
    xor     r8d, r8d
.ml:
    inc     r8d
    mov     ecx, r12d
.el:
    test    ecx, ecx
    jle     .eld
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4 - 4]
    add     edx, [rbx + rax*4]
    inc     edx
    mov     [rbx + rax*4], edx
    dec     ecx
    jmp     .el
.eld:
    movsxd  rax, r12d
    cmp     dword [rbx + rax*4], r13d
    jl      .ml
    mov     eax, r8d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
section .note.GNU-stack noalloc noexec nowrite progbits
; LeetCode 3113. Find the Number of Subarrays Where Boundary Elements Are Maximum
; long long numberOfSubarrays(int* nums, int numsSize)
;
default rel

section .bss
align 4
nb_v:   resd 100005
nb_c:   resd 100005

section .text
global numberOfSubarrays
numberOfSubarrays:
    push    rbx
    push    r12
    push    r13
    push    r14
    mov     r12d, esi
    lea     rbx, [rel nb_v]
    lea     r13, [rel nb_c]
    xor     r14d, r14d
    xor     r8, r8
    xor     ecx, ecx
.lp:
    cmp     ecx, r12d
    jge     .done
    movsxd  rax, ecx
    mov     edx, [rdi + rax*4]
.pop:
    test    r14d, r14d
    jz      .push
    mov     eax, r14d
    dec     eax
    cdqe
    cmp     dword [rbx + rax*4], edx
    jge     .cmp
    dec     r14d
    jmp     .pop
.cmp:
    mov     eax, r14d
    dec     eax
    cdqe
    cmp     dword [rbx + rax*4], edx
    jne     .push
    inc     dword [r13 + rax*4]
    movsxd  r9, dword [r13 + rax*4]
    add     r8, r9
    jmp     .nxt
.push:
    mov     eax, r14d
    cdqe
    mov     [rbx + rax*4], edx
    mov     dword [r13 + rax*4], 1
    inc     r14d
    inc     r8
.nxt:
    inc     ecx
    jmp     .lp
.done:
    mov     rax, r8
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

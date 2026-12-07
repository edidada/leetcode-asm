; LeetCode 213. House Robber II
; int rob2(int *nums, int numsSize)
; 环形拆成两段线性 DP。
;
; System V AMD64 ABI: rdi = nums, esi = n

default rel

section .text
global rob2
rob2:
    push    rbx
    push    rbp
    push    r12
    mov     rbx, rdi
    mov     ebp, esi
    cmp     ebp, 1
    jne     .two
    mov     eax, dword [rbx]
    jmp     .out
.two:
    mov     rdi, rbx
    xor     esi, esi
    mov     edx, ebp
    dec     edx
    call    rob_line
    mov     r12d, eax
    mov     rdi, rbx
    mov     esi, 1
    mov     edx, ebp
    call    rob_line
    mov     ecx, eax
    mov     eax, r12d
    cmp     eax, ecx
    jge     .out
    mov     eax, ecx
.out:
    pop     r12
    pop     rbp
    pop     rbx
    ret

rob_line:
    mov     eax, dword [rdi + rsi * 4]
    xor     r8d, r8d
    mov     ecx, esi
    inc     ecx
.l:
    cmp     ecx, edx
    jge     .d
    mov     r9d, dword [rdi + rcx * 4]
    add     r9d, r8d
    mov     r10d, eax
    cmp     r10d, r9d
    jge     .keep
    mov     r10d, r9d
.keep:
    mov     r8d, eax
    mov     eax, r10d
    inc     ecx
    jmp     .l
.d:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

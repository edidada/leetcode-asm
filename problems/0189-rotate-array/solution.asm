; LeetCode 189. Rotate Array
; void rotate(int *nums, int numsSize, int k)
; 三次反转：整体反转、前 k 反转、后 n-k 反转；k 先对 n 取模。
;
; System V AMD64 ABI

default rel

section .text
global rotate
rotate:
    test    esi, esi
    jz      .ret
    push    rbx
    push    r12
    push    r13
    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, edx
    mov     eax, r13d
    xor     edx, edx
    div     r12d
    mov     r13d, edx
    mov     rdi, rbx
    xor     esi, esi
    mov     edx, r12d
    call    rev_range
    mov     rdi, rbx
    xor     esi, esi
    mov     edx, r13d
    call    rev_range
    mov     rdi, rbx
    mov     esi, r13d
    mov     edx, r12d
    call    rev_range
    pop     r13
    pop     r12
    pop     rbx
.ret:
    ret

rev_range:
    mov     ecx, edx
    dec     ecx
    mov     eax, esi
.loop:
    cmp     eax, ecx
    jge     .done
    mov     r8d, dword [rdi + rax * 4]
    mov     r9d, dword [rdi + rcx * 4]
    mov     dword [rdi + rax * 4], r9d
    mov     dword [rdi + rcx * 4], r8d
    inc     eax
    dec     ecx
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

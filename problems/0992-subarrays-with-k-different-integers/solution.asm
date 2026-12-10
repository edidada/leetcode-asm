; LeetCode 992. Subarrays with K Different Integers
; int subarraysWithKDistinct(int* nums, int numsSize, int k)
;
; 恰好 k 个不同整数 = 最多 k 个 - 最多 k-1 个，两次滑动窗口。

section .bss
align 4
cnt: resd 20005

section .text
global subarraysWithKDistinct
subarraysWithKDistinct:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8
    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, edx
    mov     rdi, rbx
    mov     esi, r12d
    mov     edx, r13d
    call    atMost
    mov     r14d, eax
    mov     rdi, rbx
    mov     esi, r12d
    mov     edx, r13d
    dec     edx
    call    atMost
    mov     ecx, r14d
    sub     ecx, eax
    mov     eax, ecx
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; atMost(rdi=nums, esi=n, edx=k) -> eax
atMost:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8
    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, edx
    test    r13d, r13d
    jg      .go
    xor     eax, eax
    jmp     .out
.go:
    lea     rdi, [rel cnt]
    xor     eax, eax
    mov     ecx, r12d
    inc     ecx
    rep stosd
    xor     ebp, ebp
    xor     r14d, r14d
    xor     r15d, r15d
    xor     r8d, r8d
.loop:
    cmp     r8d, r12d
    jge     .done
    movsxd  rax, r8d
    mov     edx, [rbx + rax*4]
    lea     rcx, [rel cnt]
    movsxd  rdx, edx
    mov     eax, [rcx + rdx*4]
    test    eax, eax
    jnz     .nz
    inc     r14d
.nz:
    inc     dword [rcx + rdx*4]
.sh:
    cmp     r14d, r13d
    jle     .shd
    movsxd  rax, ebp
    mov     edx, [rbx + rax*4]
    lea     rcx, [rel cnt]
    movsxd  rdx, edx
    dec     dword [rcx + rdx*4]
    cmp     dword [rcx + rdx*4], 0
    jne     .nz2
    dec     r14d
.nz2:
    inc     ebp
    jmp     .sh
.shd:
    mov     eax, r8d
    sub     eax, ebp
    inc     eax
    add     r15d, eax
    inc     r8d
    jmp     .loop
.done:
    mov     eax, r15d
.out:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
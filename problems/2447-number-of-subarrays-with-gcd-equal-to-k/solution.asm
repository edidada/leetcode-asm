; LeetCode 2447. Number of Subarrays With GCD Equal to K
; int subarrayGCD(int* nums, int numsSize, int k)

section .text
global subarrayGCD
subarrayGCD:
    push    r12
    push    r13
    push    r14
    mov     r12d, edx                ; k
    mov     r13d, esi                ; n
    xor     r14d, r14d               ; ans
    xor     r9d, r9d                 ; i
.i:
    cmp     r9d, r13d
    jge     .id
    xor     r10d, r10d               ; g = 0
    mov     r11d, r9d                ; j
.j:
    cmp     r11d, r13d
    jge     .jd
    movsxd  rdx, r11d
    mov     ecx, [rdi + rdx*4]       ; c
    mov     eax, r10d
.g:
    test    ecx, ecx
    jz      .gd
    xor     edx, edx
    div     ecx
    mov     eax, ecx
    mov     ecx, edx
    jmp     .g
.gd:
    mov     r10d, eax                ; g = gcd(g, c)
    cmp     r10d, r12d
    jl      .jd                      ; gcd 单调不增，可提前退出
    jne     .nx
    inc     r14d
.nx:
    inc     r11d
    jmp     .j
.jd:
    inc     r9d
    jmp     .i
.id:
    mov     eax, r14d
    pop     r14
    pop     r13
    pop     r12
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

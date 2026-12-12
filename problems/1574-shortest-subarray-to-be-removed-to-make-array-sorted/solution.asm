; LeetCode 1574. Shortest Subarray to be Removed to Make Array Sorted
; int findLengthOfShortestSubarray(int* arr, int arrSize)

section .text
global findLengthOfShortestSubarray
findLengthOfShortestSubarray:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi
    mov     r12d, esi
    ; 前缀
    xor     ecx, ecx
.p: mov     eax, ecx
    inc     eax
    cmp     eax, r12d
    jge     .pd
    movsxd  rdx, ecx
    mov     r8d, [rbx + rdx*4]
    movsxd  rdx, eax
    cmp     r8d, [rbx + rdx*4]
    jg      .pd
    inc     ecx
    jmp     .p
.pd:
    mov     r13d, ecx
    inc     r13d                     ; 前缀长度
    cmp     r13d, r12d
    jne     .go
    xor     eax, eax
    jmp     .ret
.go:
    mov     ecx, r12d
    dec     ecx                      ; 后缀起点
.s: test    ecx, ecx
    jle     .sd
    mov     eax, ecx
    dec     eax
    movsxd  rdx, ecx
    mov     r8d, [rbx + rdx*4]
    movsxd  rdx, eax
    cmp     r8d, [rbx + rdx*4]
    jl      .sd
    dec     ecx
    jmp     .s
.sd:
    mov     r14d, ecx                ; 后缀起点
    ; ans = min(n - p, s)
    mov     eax, r12d
    sub     eax, r13d
    cmp     eax, r14d
    jle     .m1
    mov     eax, r14d
.m1:
    mov     r15d, eax
    xor     ecx, ecx                 ; i
    mov     r8d, r14d                ; j
.tw:
    cmp     ecx, r13d
    jge     .twd
    ; while j<n && arr[j] < arr[i]: j++
.adv:
    cmp     r8d, r12d
    jge     .advd
    movsxd  rdx, r8d
    mov     eax, [rbx + rdx*4]
    movsxd  rdx, ecx
    cmp     eax, [rbx + rdx*4]
    jge     .advd
    inc     r8d
    jmp     .adv
.advd:
    cmp     r8d, r12d
    jge     .twd
    mov     eax, r8d
    sub     eax, ecx
    dec     eax
    cmp     eax, r15d
    jge     .nx2
    mov     r15d, eax
.nx2:
    inc     ecx
    jmp     .tw
.twd:
    mov     eax, r15d
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

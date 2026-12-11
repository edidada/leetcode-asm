; LeetCode 2875. Minimum Size Subarray in Infinite Array
; int minSizeSubarray(int* nums, int numsSize, int target)
;
default rel

section .text
global minSizeSubarray
minSizeSubarray:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdi
    movsxd  r12, esi                ; n
    movsxd  r15, edx                ; target
    xor     r14, r14                ; S
    xor     ecx, ecx
.s:
    cmp     rcx, r12
    jge     .sd
    movsxd  rax, dword [rbx + rcx*4]
    add     r14, rax
    inc     rcx
    jmp     .s
.sd:
    test    r14, r14
    jnz     .nz
    test    r15, r15
    jnz     .m1a
    xor     eax, eax
    jmp     .ret
.m1a:
    mov     eax, -1
    jmp     .ret
.nz:
    mov     rax, r15
    cqo
    idiv    r14                     ; rax = q, rdx = r
    mov     r15, rax                ; q
    mov     r11, rdx                ; r
    test    r11, r11
    jnz     .search
    imul    rax, r12
    jmp     .ret
.search:
    xor     r10, r10                ; 窗口和
    xor     r8d, r8d                ; left
    xor     r9d, r9d                ; right
    mov     r13, r12
    add     r13, r13                ; 2n
    mov     rsi, -1                 ; best
.rl:
    cmp     r9, r13
    jge     .se
    mov     rdx, r9
    cmp     rdx, r12
    jl      .iok
    sub     rdx, r12
.iok:
    movsxd  rax, dword [rbx + rdx*4]
    add     r10, rax
.sh:
    cmp     r10, r11
    jle     .chk
    mov     rdx, r8
    cmp     rdx, r12
    jl      .lok
    sub     rdx, r12
.lok:
    movsxd  rax, dword [rbx + rdx*4]
    sub     r10, rax
    inc     r8d
    jmp     .sh
.chk:
    cmp     r10, r11
    jne     .nx
    mov     rax, r9
    sub     rax, r8
    inc     rax
    cmp     rsi, 0
    jl      .setb
    cmp     rax, rsi
    jge     .nx
.setb:
    mov     rsi, rax
.nx:
    inc     r9
    jmp     .rl
.se:
    cmp     rsi, 0
    jl      .m1b
    mov     rax, r15
    imul    rax, r12
    add     rax, rsi
    jmp     .ret
.m1b:
    mov     eax, -1
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

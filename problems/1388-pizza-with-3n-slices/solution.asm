; LeetCode 1388. Pizza With 3n Slices
; int maxSizeSlices(int* slices, int slicesSize)
;
; 环形数组中取 len/3 个互不相邻的元素：分别「去掉最后一个」和「去掉第一个」做两趟
; 线性 DP，取较大值。

section .bss
align 16
tb88: resd 90000

section .text
; int f88(int* arr, int len, int picks)  —— 线性不相邻取 picks 个的最大和
f88:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi                 ; len
    mov     r14d, edx                 ; picks
    lea     r15, [rel tb88]
    mov     eax, r14d
    inc     eax
    mov     [rel st88], eax

    lea     rdi, [rel tb88]
    mov     ecx, 90000
    mov     eax, -1000000000
    rep stosd

    mov     dword [r15], 0
    mov     eax, [rel st88]
    mov     ecx, eax
    mov     dword [r15 + rcx*4], 0    ; dp[1][0]
    cmp     r14d, 1
    jl      .i2
    lea     ecx, [rax + 1]
    mov     edx, [r12]
    mov     [r15 + rcx*4], edx        ; dp[1][1]
.i2:
    mov     ebx, 2
.row:
    cmp     ebx, r13d
    jg      .done
    mov     eax, ebx
    dec     eax
    imul    eax, [rel st88]
    mov     r8d, eax
    mov     eax, ebx
    sub     eax, 2
    imul    eax, [rel st88]
    mov     r9d, eax
    mov     eax, ebx
    imul    eax, [rel st88]
    mov     r10d, eax
    movsxd  rax, ebx
    mov     r11d, [r12 + rax*4 - 4]
    xor     ecx, ecx
.col:
    cmp     ecx, r14d
    jg      .cold
    mov     edx, r8d
    add     edx, ecx
    movsxd  rdx, edx
    mov     eax, [r15 + rdx*4]        ; dp[i-1][j]
    test    ecx, ecx
    jz      .st
    mov     edx, r9d
    add     edx, ecx
    dec     edx
    movsxd  rdx, edx
    mov     esi, [r15 + rdx*4]
    cmp     esi, -1000000000
    je      .st
    add     esi, r11d
    cmp     esi, eax
    jle     .st
    mov     eax, esi
.st:
    mov     edx, r10d
    add     edx, ecx
    movsxd  rdx, edx
    mov     [r15 + rdx*4], eax
    inc     ecx
    jmp     .col
.cold:
    inc     ebx
    jmp     .row
.done:
    mov     eax, r13d
    imul    eax, [rel st88]
    add     eax, r14d
    movsxd  rax, eax
    mov     eax, [r15 + rax*4]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

global maxSizeSlices
maxSizeSlices:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40
    mov     rbx, rdi
    mov     r12d, esi
    mov     eax, r12d
    xor     edx, edx
    mov     ecx, 3
    div     ecx
    mov     r13d, eax                 ; picks

    mov     rdi, rbx
    mov     esi, r12d
    dec     esi
    mov     edx, r13d
    call    f88
    mov     r14d, eax

    lea     rdi, [rbx + 4]
    mov     esi, r12d
    dec     esi
    mov     edx, r13d
    call    f88
    cmp     eax, r14d
    jle     .r
    mov     r14d, eax
.r:
    mov     eax, r14d
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .bss
align 16
st88: resd 1

section .note.GNU-stack noalloc noexec nowrite progbits

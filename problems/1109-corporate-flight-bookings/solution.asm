; LeetCode 1109. Corporate Flight Bookings
; int* corpFlightBookings(int** bookings, int bookingsSize, int* bookingsColSize, int n, int* returnSize)
;
; 每条预订是 [first, last, seats]，对区间 [first-1, last-1] 做加法：
; 差分数组上 diff[first-1] += seats、diff[last] -= seats，前缀和即答案。

extern malloc

section .bss
align 4
cf_diff: resd 20004

section .text
global corpFlightBookings
corpFlightBookings:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, ecx
    mov     [rsp + 0], r8

    lea     rdi, [rel cf_diff]
    xor     eax, eax
    mov     ecx, r13d
    inc     ecx
    rep stosd

    lea     r14, [rel cf_diff]
    xor     ecx, ecx
.b:
    cmp     ecx, r12d
    jge     .bd
    movsxd  rax, ecx
    mov     rdx, [rbx + rax*8]
    mov     eax, [rdx]
    mov     r10d, [rdx + 4]
    mov     r8d, [rdx + 8]
    lea     r9d, [eax - 1]
    movsxd  r9, r9d
    add     [r14 + r9*4], r8d
    movsxd  r9, r10d
    sub     [r14 + r9*4], r8d
    inc     ecx
    jmp     .b
.bd:
    movsxd  rdi, r13d
    shl     rdi, 2
    call    malloc wrt ..plt
    mov     r15, rax
    xor     ecx, ecx
    xor     edx, edx
.s:
    cmp     ecx, r13d
    jge     .sd
    movsxd  rax, ecx
    mov     eax, [r14 + rax*4]
    add     edx, eax
    movsxd  rax, ecx
    mov     [r15 + rax*4], edx
    inc     ecx
    jmp     .s
.sd:
    mov     rcx, [rsp + 0]
    mov     [rcx], r13d
    mov     rax, r15
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
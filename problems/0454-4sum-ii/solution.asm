; LeetCode 454. 4Sum II
; int fourSumCount(int *nums1, int *nums2, int *nums3, int *nums4, int n)
; 用开放寻址哈希表统计 nums1+nums2 的所有和，再查 -(nums3+nums4)。
;
; System V AMD64 ABI: rdi/rsi/rdx/rcx = 四个数组, r8d = n, 返回值 eax

default rel

section .text
global fourSumCount
fourSumCount:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24
    mov     r12, rdi
    mov     r13, rsi
    mov     r14, rdx
    mov     r15, rcx
    mov     [rsp + 16], r8d
    lea     rdi, [rel key454]
    mov     ecx, 262144
    mov     eax, 0x7fffffff
.init:
    mov     [rdi], eax
    add     rdi, 4
    dec     ecx
    jnz     .init
    mov     dword [rsp], 0
.o1:
    mov     eax, [rsp]
    cmp     eax, [rsp + 16]
    jge     .o1d
    mov     dword [rsp + 4], 0
.i1:
    mov     ecx, [rsp + 4]
    cmp     ecx, [rsp + 16]
    jge     .i1d
    movsxd  rax, dword [rsp]
    mov     eax, [r12 + rax*4]
    movsxd  rcx, dword [rsp + 4]
    add     eax, [r13 + rcx*4]
    call    ins454
    inc     dword [rsp + 4]
    jmp     .i1
.i1d:
    inc     dword [rsp]
    jmp     .o1
.o1d:
    mov     dword [rsp + 8], 0
    mov     dword [rsp], 0
.o2:
    mov     eax, [rsp]
    cmp     eax, [rsp + 16]
    jge     .o2d
    mov     dword [rsp + 4], 0
.i2:
    mov     ecx, [rsp + 4]
    cmp     ecx, [rsp + 16]
    jge     .i2d
    movsxd  rax, dword [rsp]
    mov     eax, [r14 + rax*4]
    movsxd  rcx, dword [rsp + 4]
    add     eax, [r15 + rcx*4]
    neg     eax
    call    get454
    add     [rsp + 8], eax
    inc     dword [rsp + 4]
    jmp     .i2
.i2d:
    inc     dword [rsp]
    jmp     .o2
.o2d:
    mov     eax, [rsp + 8]
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

ins454:
    mov     r8d, eax
    mov     r9d, 0x9e3779b1
    imul    eax, r9d
    and     eax, 262143
    lea     rdi, [rel key454]
    lea     rsi, [rel cnt454]
.l:
    mov     edx, [rdi + rax*4]
    cmp     edx, 0x7fffffff
    je      .new
    cmp     edx, r8d
    je      .hit
    inc     eax
    and     eax, 262143
    jmp     .l
.new:
    mov     [rdi + rax*4], r8d
    mov     dword [rsi + rax*4], 0
.hit:
    inc     dword [rsi + rax*4]
    ret

get454:
    mov     r8d, eax
    mov     r9d, 0x9e3779b1
    imul    eax, r9d
    and     eax, 262143
    lea     rdi, [rel key454]
    lea     rsi, [rel cnt454]
.l:
    mov     edx, [rdi + rax*4]
    cmp     edx, 0x7fffffff
    je      .miss
    cmp     edx, r8d
    je      .hit
    inc     eax
    and     eax, 262143
    jmp     .l
.hit:
    mov     eax, [rsi + rax*4]
    ret
.miss:
    xor     eax, eax
    ret

section .bss
key454: resd 262144
cnt454: resd 262144

section .note.GNU-stack noalloc noexec nowrite progbits

; LeetCode 1438. Longest Continuous Subarray With Absolute Diff <= Limit
; int longestSubarray(int* nums, int numsSize, int limit)
;
; 滑动窗口 + 两个单调队列（一个维护最大值下标、一个维护最小值下标）。

section .bss
mxq38: resd 100005
mnq38: resd 100005

section .text
global longestSubarray
longestSubarray:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 32

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, edx
    lea     r14, [rel mxq38]
    lea     r15, [rel mnq38]
    mov     dword [rsp], 0           ; maxhead
    mov     dword [rsp+4], 0         ; maxtail
    mov     dword [rsp+8], 0         ; minhead
    mov     dword [rsp+12], 0        ; mintail
    mov     dword [rsp+16], 0        ; l
    mov     dword [rsp+20], 0        ; ans
    xor     ecx, ecx                 ; r
.l:
    cmp     ecx, r12d
    jge     .dn
    movsxd  rax, ecx
    mov     r8d, [rbx + rax*4]       ; nums[r]
    ; 维护最大单调队列
.pb1:
    mov     edx, [rsp+4]
    cmp     edx, [rsp]
    jle     .pb1d
    dec     edx
    movsxd  rax, edx
    mov     eax, [r14 + rax*4]
    movsxd  rax, eax
    mov     edi, [rbx + rax*4]
    cmp     edi, r8d
    jg      .pb1d
    dec     dword [rsp+4]
    jmp     .pb1
.pb1d:
    movsxd  rax, dword [rsp+4]
    mov     [r14 + rax*4], ecx
    inc     dword [rsp+4]
    ; 维护最小单调队列
.pb2:
    mov     edx, [rsp+12]
    cmp     edx, [rsp+8]
    jle     .pb2d
    dec     edx
    movsxd  rax, edx
    mov     eax, [r15 + rax*4]
    movsxd  rax, eax
    mov     edi, [rbx + rax*4]
    cmp     edi, r8d
    jl      .pb2d
    dec     dword [rsp+12]
    jmp     .pb2
.pb2d:
    movsxd  rax, dword [rsp+12]
    mov     [r15 + rax*4], ecx
    inc     dword [rsp+12]
    ; 收缩窗口
.sh:
    mov     eax, [rsp+4]
    cmp     [rsp], eax
    jge     .shd
    movsxd  rax, dword [rsp]
    mov     eax, [r14 + rax*4]
    movsxd  rax, eax
    mov     r9d, [rbx + rax*4]
    movsxd  rax, dword [rsp+8]
    mov     eax, [r15 + rax*4]
    movsxd  rax, eax
    mov     r10d, [rbx + rax*4]
    sub     r9d, r10d
    cmp     r9d, r13d
    jle     .shd
    mov     edx, [rsp+16]
    inc     edx
    mov     [rsp+16], edx
    ; 弹出过期下标
.sh1:
    mov     eax, [rsp]
    cmp     eax, [rsp+4]
    jge     .sh2
    movsxd  rax, eax
    mov     eax, [r14 + rax*4]
    cmp     eax, edx
    jge     .sh2
    inc     dword [rsp]
    jmp     .sh1
.sh2:
    mov     eax, [rsp+8]
    cmp     eax, [rsp+12]
    jge     .sh
    movsxd  rax, eax
    mov     eax, [r15 + rax*4]
    cmp     eax, edx
    jge     .sh
    inc     dword [rsp+8]
    jmp     .sh2
.shd:
    mov     eax, ecx
    sub     eax, [rsp+16]
    inc     eax
    cmp     eax, [rsp+20]
    jle     .nx
    mov     [rsp+20], eax
.nx:
    inc     ecx
    jmp     .l
.dn:
    mov     eax, [rsp+20]
    add     rsp, 32
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

; LeetCode 503. Next Greater Element II
; int *nextGreaterElements(int *nums, int numsSize, int *returnSize)
;
; 单调栈扫 2n 个位置（下标对 n 取模），第一次出现的 n 个位置才入栈。

default rel

extern malloc

section .bss
align 4
st503: resd 10001

section .text

global nextGreaterElements
nextGreaterElements:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12, rdi
    mov     r13d, esi
    mov     r14, rdx

    movsxd  rdi, r13d
    shl     rdi, 2
    call    malloc wrt ..plt
    mov     rbx, rax
    mov     [r14], r13d

    xor     ecx, ecx
.init:
    cmp     ecx, r13d
    jge     .initd
    movsxd  rax, ecx
    mov     dword [rbx + rax*4], -1
    inc     ecx
    jmp     .init
.initd:
    lea     r15, [rel st503]
    mov     ebp, -1                  ; top
    xor     ecx, ecx                 ; i
    mov     r11d, r13d
    add     r11d, r13d               ; 2n
.loop:
    cmp     ecx, r11d
    jge     .done
    mov     r8d, ecx
    cmp     r8d, r13d
    jl      .idx_ok
    sub     r8d, r13d
.idx_ok:
    movsxd  rax, r8d
    mov     r9d, [r12 + rax*4]       ; nums[idx]
.pop:
    test    ebp, ebp
    js      .push
    movsxd  rax, ebp
    mov     r10d, [r15 + rax*4]      ; stack top index
    movsxd  rdx, r10d
    cmp     [r12 + rdx*4], r9d
    jge     .push
    mov     [rbx + rdx*4], r9d
    dec     ebp
    jmp     .pop
.push:
    cmp     ecx, r13d
    jge     .next
    inc     ebp
    movsxd  rax, ebp
    mov     [r15 + rax*4], r8d
.next:
    inc     ecx
    jmp     .loop
.done:
    mov     rax, rbx
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
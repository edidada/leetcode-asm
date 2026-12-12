; LeetCode 1306. Jump Game III
; bool canReach(int* arr, int arrSize, int start)
;
; 从 start 出发做 DFS，值为 0 即成功；visited 防止重复访问。

section .bss
align 16
vis06: resd 50000
stk06: resd 50000

section .text
global canReach
canReach:
    push    rbx
    push    r12
    push    r13
    push    r14

    mov     rbx, rdi
    mov     r12d, esi
    lea     r13, [rel vis06]
    lea     r14, [rel stk06]

    xor     ecx, ecx
.cl:
    cmp     ecx, r12d
    jge     .go
    mov     dword [r13 + rcx*4], 0
    inc     ecx
    jmp     .cl
.go:
    mov     [r14], edx
    mov     dword [r13 + rdx*4], 1
    mov     r8d, 1                    ; 栈顶
.lp:
    test    r8d, r8d
    jz      .no
    dec     r8d
    mov     ecx, [r14 + r8*4]
    mov     eax, [rbx + rcx*4]
    test    eax, eax
    jz      .yes
    mov     r9d, ecx
    add     r9d, eax                  ; +arr[i]
    mov     r10d, ecx
    sub     r10d, eax                 ; -arr[i]
    cmp     r9d, r12d
    jge     .n1
    cmp     dword [r13 + r9*4], 0
    jne     .n1
    mov     dword [r13 + r9*4], 1
    mov     [r14 + r8*4], r9d
    inc     r8d
.n1:
    test    r10d, r10d
    js      .lp
    cmp     dword [r13 + r10*4], 0
    jne     .lp
    mov     dword [r13 + r10*4], 1
    mov     [r14 + r8*4], r10d
    inc     r8d
    jmp     .lp
.yes:
    mov     eax, 1
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret
.no:
    xor     eax, eax
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
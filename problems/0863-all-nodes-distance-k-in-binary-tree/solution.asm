; 863. All Nodes Distance K in Binary Tree
; int *distanceK(struct TreeNode *root, struct TreeNode *target, int k, int *returnSize)
; 先 DFS 建立左右孩子下标表，再从 target 出发按 左/右/父 三方向 BFS 求距离 k 的节点。
default rel
section .bss
align 32
nodes863: resq 501
par863:   resd 501
l863:     resd 501
r863:     resd 501
st863:    resd 501
dist863:  resd 501
q863:     resd 501
res863:   resd 501
section .text
global distanceK
distanceK:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8
    mov     r12, rdi
    mov     r13d, esi
    mov     r14d, edx
    mov     r15, rcx
    lea     rbx, [rel nodes863]
    lea     rbp, [rel par863]
    lea     rdi, [rel st863]
    mov     [rbx], r12
    mov     dword [rbp], -1
    lea     rax, [rel l863]
    mov     dword [rax], -1
    lea     rax, [rel r863]
    mov     dword [rax], -1
    mov     dword [rdi], 0
    mov     r8d, 1
    mov     r9d, 1
.wl:
    test    r8d, r8d
    jz      .wld
    dec     r8d
    movsxd  rax, r8d
    mov     eax, [rdi + rax*4]
    movsxd  rcx, eax
    mov     rdx, [rbx + rcx*8]
    mov     r10, [rdx + 8]
    test    r10, r10
    jz      .nl
    movsxd  rax, r9d
    mov     [rbx + rax*8], r10
    mov     [rbp + rax*4], ecx
    lea     rsi, [rel l863]
    mov     [rsi + rcx*4], eax
    lea     rsi, [rel r863]
    mov     dword [rsi + rax*4], -1
    mov     [rdi + rax*4], eax
    inc     r8d
    inc     r9d
.nl:
    mov     r10, [rdx + 16]
    test    r10, r10
    jz      .nr
    movsxd  rax, r9d
    mov     [rbx + rax*8], r10
    mov     [rbp + rax*4], ecx
    lea     rsi, [rel r863]
    mov     [rsi + rcx*4], eax
    mov     dword [rsi + rax*4], -1
    mov     [rdi + rax*4], eax
    inc     r8d
    inc     r9d
.nr:
    jmp     .wl
.wld:
    mov     [rsp], r9d
    xor     ecx, ecx
.ft:
    cmp     ecx, r9d
    jge     .ftd
    movsxd  rax, ecx
    mov     rdx, [rbx + rax*8]
    mov     eax, [rdx]
    cmp     eax, r13d
    je      .ftd
    inc     ecx
    jmp     .ft
.ftd:
    mov     r10d, ecx
    lea     rdi, [rel dist863]
    mov     ecx, r9d
    mov     eax, -1
.zd:
    mov     [rdi + rcx*4 - 4], eax
    dec     ecx
    jnz     .zd
    lea     rsi, [rel q863]
    movsxd  rax, r10d
    mov     dword [rdi + rax*4], 0
    mov     [rsi], r10d
    lea     rbx, [rel l863]
    lea     rbp, [rel r863]
    lea     r12, [rel par863]
    xor     r8d, r8d
    mov     r11d, 1
.bf:
    cmp     r8d, r11d
    jge     .bfd
    movsxd  rax, r8d
    mov     ecx, [rsi + rax*4]
    inc     r8d
    movsxd  rax, ecx
    mov     edx, [rdi + rax*4]
    cmp     edx, r14d
    jge     .bf
    movsxd  rax, ecx
    mov     r13d, [rbx + rax*4]
    test    r13d, r13d
    js      .s1
    movsxd  rax, r13d
    cmp     dword [rdi + rax*4], -1
    jne     .s1
    lea     r9d, [rdx + 1]
    mov     [rdi + rax*4], r9d
    movsxd  rax, r11d
    mov     [rsi + rax*4], r13d
    inc     r11d
.s1:
    movsxd  rax, ecx
    mov     r13d, [rbp + rax*4]
    test    r13d, r13d
    js      .s2
    movsxd  rax, r13d
    cmp     dword [rdi + rax*4], -1
    jne     .s2
    lea     r9d, [rdx + 1]
    mov     [rdi + rax*4], r9d
    movsxd  rax, r11d
    mov     [rsi + rax*4], r13d
    inc     r11d
.s2:
    movsxd  rax, ecx
    mov     r13d, [r12 + rax*4]
    test    r13d, r13d
    js      .s3
    movsxd  rax, r13d
    cmp     dword [rdi + rax*4], -1
    jne     .s3
    lea     r9d, [rdx + 1]
    mov     [rdi + rax*4], r9d
    movsxd  rax, r11d
    mov     [rsi + rax*4], r13d
    inc     r11d
.s3:
    jmp     .bf
.bfd:
    lea     rbp, [rel nodes863]
    xor     ecx, ecx
    xor     r9d, r9d
.cl:
    cmp     ecx, [rsp]
    jge     .cld
    movsxd  rax, ecx
    cmp     dword [rdi + rax*4], r14d
    jne     .cln
    mov     rdx, [rbp + rax*8]
    mov     edx, [rdx]
    lea     rax, [rel res863]
    mov     [rax + r9*4], edx
    inc     r9d
.cln:
    inc     ecx
    jmp     .cl
.cld:
    mov     [r15], r9d
    lea     rax, [rel res863]
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
section .note.GNU-stack noalloc noexec nowrite progbits
; LeetCode 515. Find Largest Value in Each Tree Row
; int *largestValues(struct TreeNode *root, int *returnSize)

default rel

extern malloc

section .bss
align 8
q515: resq 10001

section .text

global largestValues
largestValues:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 16

    mov     [rsp], rdi               ; root
    mov     r15, rsi
    mov     edi, 40004
    call    malloc wrt ..plt
    mov     rbx, rax

    lea     r12, [rel q515]
    xor     r13d, r13d               ; head
    xor     r14d, r14d               ; tail
    xor     ebp, ebp                 ; 层数
    mov     rax, [rsp]
    test    rax, rax
    jz      .done
    mov     [r12], rax
    mov     r14d, 1
.while:
    cmp     r13d, r14d
    jge     .done
    mov     ecx, r14d
    sub     ecx, r13d
    mov     [rsp + 8], ecx           ; 本层结点数
    mov     dword [rsp + 12], 0x80000000
.level:
    movsxd  rax, r13d
    mov     rdx, [r12 + rax*8]
    inc     r13d
    mov     eax, [rdx]
    cmp     eax, [rsp + 12]
    jle     .nomax
    mov     [rsp + 12], eax
.nomax:
    mov     r8, [rdx + 8]
    test    r8, r8
    jz      .noleft
    movsxd  rax, r14d
    mov     [r12 + rax*8], r8
    inc     r14d
.noleft:
    mov     r8, [rdx + 16]
    test    r8, r8
    jz      .noright
    movsxd  rax, r14d
    mov     [r12 + rax*8], r8
    inc     r14d
.noright:
    dec     dword [rsp + 8]
    jnz     .level
    movsxd  rax, ebp
    mov     edx, [rsp + 12]
    mov     [rbx + rax*4], edx
    inc     ebp
    jmp     .while
.done:
    mov     [r15], ebp
    mov     rax, rbx
    add     rsp, 16
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
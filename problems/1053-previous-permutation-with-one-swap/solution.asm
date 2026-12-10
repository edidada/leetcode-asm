; LeetCode 1053. Previous Permutation With One Swap
; int* prevPermOpt1(int* arr, int arrSize, int* returnSize)
;
; 从右往左找第一个 a[i] > a[i+1]；再往右找小于 a[i] 的最大值（跳过相等取最左），
; 交换这两个位置即可得到字典序上一个排列。

extern malloc

section .text
global prevPermOpt1
prevPermOpt1:
    push    rbx
    push    r12
    push    r13
    push    r14
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    mov     [rsp], rdx

    movsxd  rdi, r12d
    shl     rdi, 2
    call    malloc wrt ..plt
    mov     r13, rax
    xor     ecx, ecx
.cp:
    cmp     ecx, r12d
    jge     .cpd
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]
    mov     [r13 + rax*4], edx
    inc     ecx
    jmp     .cp
.cpd:
    mov     r14d, r12d
    sub     r14d, 2
.i:
    test    r14d, r14d
    js      .done
    movsxd  rax, r14d
    mov     edx, [r13 + rax*4]
    mov     ecx, r14d
    inc     ecx
    movsxd  rcx, ecx
    cmp     edx, [r13 + rcx*4]
    jg      .found
    dec     r14d
    jmp     .i
.found:
    mov     ecx, r12d
    dec     ecx
.j:
    movsxd  rax, ecx
    mov     edx, [r13 + rax*4]
    movsxd  rax, r14d
    cmp     edx, [r13 + rax*4]
    jl      .jd
    dec     ecx
    jmp     .j
.jd:
    mov     eax, ecx
    dec     eax
    cmp     eax, r14d
    jle     .dd
    movsxd  rax, eax
    mov     edx, [r13 + rax*4]
    movsxd  rax, ecx
    cmp     edx, [r13 + rax*4]
    jne     .dd
    dec     ecx
    jmp     .jd
.dd:
    movsxd  rax, r14d
    movsxd  rdx, ecx
    mov     r8d, [r13 + rax*4]
    mov     r9d, [r13 + rdx*4]
    mov     [r13 + rax*4], r9d
    mov     [r13 + rdx*4], r8d
.done:
    mov     rcx, [rsp]
    mov     [rcx], r12d
    mov     rax, r13
    add     rsp, 8
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
; LeetCode 962. Maximum Width Ramp
; int maxWidthRamp(int* nums, int numsSize)
;
; 从左往右维护严格递减的候选左端点栈，再从右往左扫描并弹栈更新宽度。

%define MAXN 5000

section .bss
align 4
stk: resd MAXN

section .text
global maxWidthRamp
maxWidthRamp:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    lea     r13, [rel stk]
    mov     dword [r13], 0
    xor     r14d, r14d         ; 栈顶
    mov     ecx, 1
.build:
    cmp     ecx, r12d
    jge     .buildd
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]
    movsxd  rax, r14d
    mov     eax, [r13 + rax*4]
    movsxd  rax, eax
    cmp     edx, [rbx + rax*4]
    jge     .bn
    inc     r14d
    movsxd  rax, r14d
    mov     [r13 + rax*4], ecx
.bn:
    inc     ecx
    jmp     .build
.buildd:
    xor     r15d, r15d         ; 最优
    mov     ecx, r12d
    dec     ecx
.scan:
    test    ecx, ecx
    js      .scand
    movsxd  rax, ecx
    mov     r8d, [rbx + rax*4]     ; nums[i]
.pop:
    test    r14d, r14d
    js      .popd
    movsxd  rax, r14d
    mov     eax, [r13 + rax*4]     ; 栈顶下标
    movsxd  rax, eax
    cmp     [rbx + rax*4], r8d
    jg      .popd
    movsxd  rax, r14d
    mov     eax, [r13 + rax*4]
    mov     r9d, ecx
    sub     r9d, eax
    cmp     r9d, r15d
    jle     .pn
    mov     r15d, r9d
.pn:
    dec     r14d
    jmp     .pop
.popd:
    dec     ecx
    jmp     .scan
.scand:
    mov     eax, r15d
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
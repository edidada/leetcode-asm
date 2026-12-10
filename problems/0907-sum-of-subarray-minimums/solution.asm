; LeetCode 907. Sum of Subarray Minimums
; int sumSubarrayMins(int* arr, int arrSize)
;
; 单调栈：弹出 j 时，其作为最小值的子数组数为 (j - 左边更小元素位置) * (右边更小或相等位置 - j)。

%define MAXN 40000
%define MOD 1000000007

section .bss
align 4
stk: resd MAXN

section .text
global sumSubarrayMins
sumSubarrayMins:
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
    xor     r14d, r14d         ; sp
    xor     r15, r15           ; 总和
    xor     ebp, ebp           ; i
.loop:
    cmp     ebp, r12d
    jg      .after
    ; 当前值：i<n 取 arr[i]，i==n 视为无穷小（哨兵 0）
    xor     r8d, r8d
    cmp     ebp, r12d
    jge     .pop
    movsxd  rax, ebp
    mov     r8d, [rbx + rax*4]
.pop:
    test    r14d, r14d
    jz      .push
    movsxd  rax, r14d
    mov     ecx, [r13 + rax*4 - 4]   ; 栈顶下标
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]
    cmp     edx, r8d
    jl      .push
    ; 弹出
    dec     r14d
    movsxd  rax, r14d
    mov     ecx, [r13 + rax*4]       ; j
    ; left = sp>0 ? stk[sp-1] : -1
    mov     r9d, -1
    test    r14d, r14d
    jz      .lset
    movsxd  rax, r14d
    mov     r9d, [r13 + rax*4 - 4]
.lset:
    mov     eax, ecx
    sub     eax, r9d                 ; j - left
    mov     r10d, ebp
    sub     r10d, ecx                ; i - j
    movsxd  rax, ecx
    movsxd  r11, dword [rbx + rax*4]
    imul    r11, r11
    mov     r11, r11                 ; 清理
    movsxd  r11, dword [rbx + rax*4]
    mov     eax, ecx
    sub     eax, r9d
    movsxd  rax, eax
    imul    r11, rax
    mov     r10d, ebp
    sub     r10d, ecx
    movsxd  r10, r10d
    imul    r11, r10
    add     r15, r11
    mov     rax, r15
    xor     edx, edx
    mov     ecx, MOD
    div     rcx
    mov     r15, rdx
    jmp     .pop
.push:
    cmp     ebp, r12d
    jge     .after
    movsxd  rax, r14d
    mov     [r13 + rax*4], ebp
    inc     r14d
    inc     ebp
    jmp     .loop
.after:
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
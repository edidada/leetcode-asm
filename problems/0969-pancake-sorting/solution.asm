; LeetCode 969. Pancake Sorting
; int* pancakeSort(int* arr, int arrSize, int* returnSize)
;
; 从大到小归位：把当前最大值翻到最前（若不在首位），再连翻到末尾位置。

%define MAXN 1024

section .bss
align 4
ops: resd MAXN * 3

section .text
global pancakeSort
pancakeSort:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13, rdx
    lea     r14, [rel ops]
    xor     r15d, r15d         ; 操作个数

    mov     ebp, r12d          ; 当前待排序规模
.size:
    cmp     ebp, 1
    jle     .sized
    ; 找 [0, ebp) 内最大值下标
    xor     r8d, r8d           ; 最大下标
    mov     r9d, [rbx]         ; 最大值
    mov     ecx, 1
.find:
    cmp     ecx, ebp
    jge     .findd
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]
    cmp     edx, r9d
    jle     .fn
    mov     r9d, edx
    mov     r8d, ecx
.fn:
    inc     ecx
    jmp     .find
.findd:
    ; 已经在末尾就跳过
    mov     eax, ebp
    dec     eax
    cmp     r8d, eax
    je      .nextsize
    test    r8d, r8d
    jz      .noflip1
    ; 记录 r8+1 并翻转前缀
    mov     eax, r8d
    inc     eax
    movsxd  rcx, r15d
    mov     [r14 + rcx*4], eax
    inc     r15d
    mov     edx, r8d           ; 翻转区间 [0, r8]
.flip1:
    xor     ecx, ecx
.f1:
    cmp     ecx, edx
    jge     .noflip1
    movsxd  rax, ecx
    mov     r9d, [rbx + rax*4]
    movsxd  rax, edx
    mov     r10d, [rbx + rax*4]
    movsxd  rax, ecx
    mov     [rbx + rax*4], r10d
    movsxd  rax, edx
    mov     [rbx + rax*4], r9d
    inc     ecx
    dec     edx
    jmp     .f1
.noflip1:
    ; 记录 ebp 并翻转 [0, ebp-1]
    movsxd  rcx, r15d
    mov     [r14 + rcx*4], ebp
    inc     r15d
    xor     ecx, ecx
    mov     edx, ebp
    dec     edx
.f2:
    cmp     ecx, edx
    jge     .nextsize
    movsxd  rax, ecx
    mov     r9d, [rbx + rax*4]
    movsxd  rax, edx
    mov     r10d, [rbx + rax*4]
    movsxd  rax, ecx
    mov     [rbx + rax*4], r10d
    movsxd  rax, edx
    mov     [rbx + rax*4], r9d
    inc     ecx
    dec     edx
    jmp     .f2
.nextsize:
    dec     ebp
    jmp     .size
.sized:
    mov     [r13], r15d
    mov     rax, r14
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
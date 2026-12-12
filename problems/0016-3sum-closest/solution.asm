; LeetCode 16. 3Sum Closest
; int threeSumClosest(int *nums, int numsSize, int target)
;
; 把 nums 拷进 .bss 缓冲后插入排序（不修改调用方数组），再双指针夹逼：
; 固定 i，l = i+1、r = n-1，按三数之和与 target 的大小关系移动指针，
; 全程维护「与 target 差值绝对值最小」的和。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = target

default rel

%define MAXN 500

section .bss
align 4
ts_buf: resd MAXN

section .text

global threeSumClosest
threeSumClosest:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    mov     r14d, edx               ; target
    lea     rbx, [rel ts_buf]

    xor     ecx, ecx
.cp:
    cmp     ecx, r13d
    jge     .cp_done
    mov     eax, dword [r12 + rcx*4]
    mov     dword [rbx + rcx*4], eax
    inc     ecx
    jmp     .cp
.cp_done:

    mov     ecx, 1                  ; 插入排序
.ins_outer:
    cmp     ecx, r13d
    jge     .sorted
    mov     eax, dword [rbx + rcx*4]
    mov     edx, ecx
    dec     edx
.ins_inner:
    cmp     edx, 0
    jl      .ins_place
    mov     r8d, dword [rbx + rdx*4]
    cmp     r8d, eax
    jle     .ins_place
    mov     dword [rbx + rdx*4 + 4], r8d
    dec     edx
    jmp     .ins_inner
.ins_place:
    lea     r8d, [rdx + 1]
    mov     dword [rbx + r8*4], eax
    inc     ecx
    jmp     .ins_outer
.sorted:

    mov     r15d, dword [rbx]       ; best
    add     r15d, dword [rbx + 4]
    add     r15d, dword [rbx + 8]
    mov     r11d, r15d              ; bestd = |best - target|
    sub     r11d, r14d
    mov     ecx, r11d
    sar     ecx, 31
    xor     r11d, ecx
    sub     r11d, ecx

    xor     r8d, r8d                ; i
.outer:
    mov     eax, r13d
    sub     eax, 2
    cmp     r8d, eax
    jge     .done
    lea     r9d, [r8d + 1]          ; l
    mov     r10d, r13d
    dec     r10d                    ; r
.inner:
    cmp     r9d, r10d
    jge     .next_i
    mov     eax, dword [rbx + r8*4]
    add     eax, dword [rbx + r9*4]
    add     eax, dword [rbx + r10*4]
    cmp     eax, r14d
    je      .exact

    mov     edx, eax                ; ad = |s - target|
    sub     edx, r14d
    mov     ecx, edx
    sar     ecx, 31
    xor     edx, ecx
    sub     edx, ecx
    cmp     edx, r11d
    jge     .no_better
    mov     r11d, edx
    mov     r15d, eax
.no_better:
    cmp     eax, r14d
    jl      .inc_l
    dec     r10d
    jmp     .inner
.inc_l:
    inc     r9d
    jmp     .inner
.next_i:
    inc     r8d
    jmp     .outer
.exact:
    mov     r15d, eax
.done:
    mov     eax, r15d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

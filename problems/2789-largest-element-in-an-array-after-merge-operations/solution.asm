; LeetCode 2789. Largest Element in an Array after Merge Operations
; long long maxArrayValue(int* nums, int numsSize)
;
; 从右往左：若左侧元素不大于当前和，就合并进来；否则重新开始。

section .text
global maxArrayValue
maxArrayValue:
    mov     ecx, esi
    dec     ecx
    movsxd  rax, ecx
    mov     eax, [rdi + rax*4]
    movsxd  r8, eax                 ; cur
    dec     ecx
.l:
    cmp     ecx, 0
    jl      .ld
    movsxd  rax, ecx
    mov     edx, [rdi + rax*4]
    movsxd  rdx, edx
    cmp     rdx, r8
    jg      .reset
    add     r8, rdx
    jmp     .nx
.reset:
    mov     r8, rdx
.nx:
    dec     ecx
    jmp     .l
.ld:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

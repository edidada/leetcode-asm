; LeetCode 330. Patching Array
; int minPatches(int *nums, int numsSize, int n)
;
; 贪心：miss 表示当前能覆盖的连续区间右端 +1（初始 1）。若 nums[i] <= miss 就用它扩展，
; 否则必须补一个 miss，补数个数加一。全程 64 位。

default rel

section .text

global minPatches
minPatches:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14

    mov     r12, rdi
    mov     r13d, esi
    movsxd  r14, edx
    mov     rbx, 1
    xor     ebp, ebp
    xor     ecx, ecx
.loop:
    cmp     rbx, r14
    jg      .done
    cmp     ecx, r13d
    jge     .patch
    movsxd  rax, ecx
    movsxd  rdx, dword [r12 + rax*4]
    cmp     rdx, rbx
    jg      .patch
    add     rbx, rdx
    inc     ecx
    jmp     .loop
.patch:
    add     rbx, rbx
    inc     ebp
    jmp     .loop
.done:
    mov     eax, ebp
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
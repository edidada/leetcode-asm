; LeetCode 2996. Smallest Missing Integer Greater Than Sequential Prefix Sum
; int missingInteger(int *nums, int numsSize)
; 先求最长的连续递增前缀和，再从该和开始寻找未在数组中出现的整数。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .bss
align 1
seen:   resb 4096

section .text
global missingInteger
missingInteger:
    mov     r8, rdi                 ; 保存 nums

    lea     rdi, [rel seen]
    xor     eax, eax
    mov     ecx, 4096
    rep stosb

    ; 标记数组中出现过的值
    xor     ecx, ecx
.mark:
    cmp     ecx, esi
    jge     .marked
    mov     eax, dword [r8 + rcx*4]
    lea     rdi, [rel seen]
    mov     byte [rdi + rax], 1
    inc     ecx
    jmp     .mark

.marked:
    ; 最长连续递增前缀和
    movsxd  r9, dword [r8]
    mov     ecx, 1
.seq:
    cmp     ecx, esi
    jge     .find
    mov     eax, dword [r8 + rcx*4 - 4]
    inc     eax
    cmp     eax, dword [r8 + rcx*4]
    jne     .find
    movsxd  rax, dword [r8 + rcx*4]
    add     r9, rax
    inc     ecx
    jmp     .seq

.find:
    lea     rdi, [rel seen]
.search:
    cmp     r9, 4096
    jge     .found
    cmp     byte [rdi + r9], 0
    je      .found
    inc     r9
    jmp     .search

.found:
    mov     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

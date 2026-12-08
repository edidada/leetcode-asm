; LeetCode 3514. Number of Unique XOR Triplets II
; int uniqueXorTriplets(int *nums, int numsSize)
; nums[i] <= 1500，异或结果 < 2048。
; 先求所有二元组 (i <= j) 的异或集合，再与每个 nums[k] 异或得到三元组集合。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .bss
align 1
ux_pairs:
    resb 2048
ux_trips:
    resb 2048

section .text
global uniqueXorTriplets
uniqueXorTriplets:
    lea     r8, [rel ux_pairs]
    lea     r9, [rel ux_trips]

    ; 清空静态标记数组
    xor     ecx, ecx
.clear:
    mov     byte [r8 + rcx], 0
    mov     byte [r9 + rcx], 0
    inc     ecx
    cmp     ecx, 2048
    jl      .clear

    ; 二元组异或
    xor     ecx, ecx                ; i
.pi:
    cmp     ecx, esi
    jge     .pd
    mov     edx, ecx                ; j
.pj:
    cmp     edx, esi
    jge     .pnext
    movsxd  rax, ecx
    mov     eax, [rdi + rax*4]
    movsxd  r10, edx
    mov     r11d, [rdi + r10*4]
    xor     eax, r11d
    mov     byte [r8 + rax], 1
    inc     edx
    jmp     .pj
.pnext:
    inc     ecx
    jmp     .pi
.pd:

    ; 二元组异或 ^ 单个元素
    xor     ecx, ecx                ; p
.ti:
    cmp     ecx, 2048
    jge     .td
    cmp     byte [r8 + rcx], 0
    je      .tnext
    xor     edx, edx                ; k
.tj:
    cmp     edx, esi
    jge     .tnext
    mov     eax, ecx
    movsxd  r10, edx
    mov     r11d, [rdi + r10*4]
    xor     eax, r11d
    mov     byte [r9 + rax], 1
    inc     edx
    jmp     .tj
.tnext:
    inc     ecx
    jmp     .ti
.td:

    ; 统计
    xor     eax, eax
    xor     ecx, ecx
.cnt:
    cmp     ecx, 2048
    jge     .done
    movzx   edx, byte [r9 + rcx]
    add     eax, edx
    inc     ecx
    jmp     .cnt
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

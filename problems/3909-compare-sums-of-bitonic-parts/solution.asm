; LeetCode 3909. Compare Sums of Bitonic Parts
; int compareBitonicSums(int *nums, int numsSize)
; 找到峰值（第一个开始下降的位置），分别累加上升段与下降段，峰值重复计入两边。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text
global compareBitonicSums
compareBitonicSums:
    xor     ecx, ecx
.peak:
    lea     eax, [rcx + 1]
    cmp     eax, esi
    jge     .sum
    mov     r8d, [rdi + rcx*4]
    movsxd  rdx, eax
    cmp     r8d, [rdi + rdx*4]
    jle     .next
    jmp     .sum
.next:
    inc     ecx
    jmp     .peak
.sum:
    xor     r8d, r8d                ; 上升段和
    xor     r9d, r9d                ; 下降段和
    xor     edx, edx
.asc:
    cmp     edx, ecx
    jg      .desc
    movsxd  rax, edx
    add     r8d, [rdi + rax*4]
    inc     edx
    jmp     .asc
.desc:
    mov     edx, ecx
.dloop:
    cmp     edx, esi
    jge     .cmp
    movsxd  rax, edx
    add     r9d, [rdi + rax*4]
    inc     edx
    jmp     .dloop
.cmp:
    cmp     r8d, r9d
    jg      .zero
    jl      .one
    mov     eax, -1
    ret
.zero:
    xor     eax, eax
    ret
.one:
    mov     eax, 1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
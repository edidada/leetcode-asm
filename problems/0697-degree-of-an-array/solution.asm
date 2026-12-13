; LeetCode 697. Degree of an Array
; int findShortestSubArray(int *nums, int numsSize)
; 统计每个值的出现次数、首次与末次下标；取次数最大（degree）的值里跨度最短的。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global findShortestSubArray
findShortestSubArray:
    push    rbx
    push    r12
    push    r13
    lea     rbx, [rel first697]
    lea     r12, [rel cnt697]
    lea     r13, [rel last697]
    mov     ecx, 49999
.init:
    mov     dword [rbx + rcx*4], -1
    mov     dword [r12 + rcx*4], 0
    dec     ecx
    jns     .init
    xor     ecx, ecx
.scan:
    cmp     ecx, esi
    jge     .agg
    movsxd  rax, ecx
    mov     edx, [rdi + rax*4]
    movsxd  rdx, edx
    cmp     dword [rbx + rdx*4], -1
    jne     .seen
    mov     [rbx + rdx*4], ecx
.seen:
    inc     dword [r12 + rdx*4]
    mov     [r13 + rdx*4], ecx
    inc     ecx
    jmp     .scan
.agg:
    xor     r8d, r8d
    xor     ecx, ecx
.m1:
    cmp     ecx, 50000
    jge     .m2s
    mov     eax, [r12 + rcx*4]
    cmp     eax, r8d
    jle     .m1n
    mov     r8d, eax
.m1n:
    inc     ecx
    jmp     .m1
.m2s:
    mov     r9d, 0x7fffffff
    xor     ecx, ecx
.m2:
    cmp     ecx, 50000
    jge     .done
    cmp     [r12 + rcx*4], r8d
    jne     .m2n
    mov     eax, [r13 + rcx*4]
    sub     eax, [rbx + rcx*4]
    inc     eax
    cmp     eax, r9d
    jge     .m2n
    mov     r9d, eax
.m2n:
    inc     ecx
    jmp     .m2
.done:
    mov     eax, r9d
    pop     r13
    pop     r12
    pop     rbx
    ret

section .bss
first697: resd 50000
cnt697:   resd 50000
last697:  resd 50000

section .note.GNU-stack noalloc noexec nowrite progbits

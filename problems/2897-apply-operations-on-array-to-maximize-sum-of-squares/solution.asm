; LeetCode 2897. Apply Operations on Array to Maximize Sum of Squares
; int maxSum(int* nums, int numsSize, int k)
;
default rel

section .bss
align 4
cnt9c:  resd 32

section .text
global maxSum
maxSum:
    push    rbx
    mov     r10d, edx               ; k
    lea     r8, [rel cnt9c]
    xor     ecx, ecx
.z:
    cmp     ecx, 32
    jge     .zd
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    jmp     .z
.zd:
    xor     r9d, r9d
.ol:
    cmp     r9d, esi
    jge     .old
    movsxd  rax, r9d
    mov     edx, [rdi + rax*4]
    xor     ecx, ecx
.bl:
    cmp     ecx, 31
    jge     .bld
    bt      edx, ecx
    jnc     .bn
    inc     dword [r8 + rcx*4]
.bn:
    inc     ecx
    jmp     .bl
.bld:
    inc     r9d
    jmp     .ol
.old:
    cmp     r10d, 31
    jle     .kok
    mov     r10d, 31
.kok:
    xor     ebx, ebx                ; 答案
    xor     r11d, r11d              ; i
.bi:
    cmp     r11d, r10d
    jge     .bid
    xor     edi, edi                ; 第 i 个元素
    xor     ecx, ecx
.bb:
    cmp     ecx, 31
    jge     .bbd
    cmp     dword [r8 + rcx*4], r11d
    jle     .bbn
    mov     eax, 1
    shl     eax, cl
    or      edi, eax
.bbn:
    inc     ecx
    jmp     .bb
.bbd:
    mov     eax, edi
    imul    rax, rax
    mov     rcx, 1000000007
    xor     edx, edx
    div     rcx
    add     rbx, rdx
    mov     rax, rbx
    xor     edx, edx
    div     rcx
    mov     rbx, rdx
    inc     r11d
    jmp     .bi
.bid:
    mov     rax, rbx
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

; LeetCode 2460. Apply Operations to an Array
; int *applyOperations(int *nums, int numsSize, int *returnSize)
; 第一遍：若相邻元素相等，前一个翻倍、后一个置 0。
; 第二遍：原地收紧，把所有非零元素移到前面，返回新长度。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

default rel

section .text
global applyOperations
applyOperations:
    mov     r8, rdi
    xor     ecx, ecx

.op_loop:
    lea     eax, [rcx + 1]
    cmp     eax, esi
    jge     .compact
    mov     r9d, dword [r8 + rcx*4]
    cmp     r9d, dword [r8 + rcx*4 + 4]
    jne     .op_next
    add     r9d, r9d
    mov     dword [r8 + rcx*4], r9d
    mov     dword [r8 + rcx*4 + 4], 0
.op_next:
    inc     ecx
    jmp     .op_loop

.compact:
    xor     ecx, ecx                ; read index
    xor     eax, eax                ; write index
.compact_loop:
    cmp     ecx, esi
    jge     .done
    mov     r9d, dword [r8 + rcx*4]
    test    r9d, r9d
    jz      .skip
    mov     dword [r8 + rax*4], r9d
    inc     eax
.skip:
    inc     ecx
    jmp     .compact_loop

.done:
    mov     ecx, eax
.zero_tail:
    cmp     ecx, esi
    jge     .finish
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    jmp     .zero_tail

.finish:
    mov     dword [rdx], esi
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

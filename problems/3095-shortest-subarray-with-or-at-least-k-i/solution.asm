; LeetCode 3095. Shortest Subarray With OR at Least K I
; int minimumSubarrayLength(int *nums, int numsSize, int k)
; 枚举左端点并向右累 OR，第一次达到 k 时更新最短长度。O(n^2)。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, 返回值 eax

default rel

section .text
global minimumSubarrayLength
minimumSubarrayLength:
    test    edx, edx
    jz      .one                    ; k = 0 时单个元素即可
    mov     r8d, 0x7fffffff         ; 最短长度
    xor     ecx, ecx                ; 左端点 i
.outer:
    cmp     ecx, esi
    jge     .done
    xor     r9d, r9d                ; 当前 OR
    mov     r10d, ecx               ; 右端点 j
.inner:
    cmp     r10d, esi
    jge     .next_i
    mov     eax, dword [rdi + r10*4]
    or      r9d, eax
    mov     eax, r10d
    sub     eax, ecx
    inc     eax                     ; 子数组长度
    cmp     r9d, edx
    jl      .next_j
    cmp     eax, r8d
    jge     .next_j
    mov     r8d, eax
    jmp     .next_i                 ; 再向右只会更长
.next_j:
    inc     r10d
    jmp     .inner
.next_i:
    inc     ecx
    jmp     .outer
.done:
    cmp     r8d, 0x7fffffff
    je      .none
    mov     eax, r8d
    ret
.none:
    mov     eax, -1
    ret
.one:
    mov     eax, 1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

; LeetCode 2856. Minimum Array Length After Pair Removals
; int minLengthAfterRemovals(int* nums, int numsSize)
;
; 输入已升序。设出现次数最多的值有 mx 个：
; mx > n-mx 时剩下 mx-(n-mx)，否则剩下 n 的奇偶性。

section .text
global minLengthAfterRemovals
minLengthAfterRemovals:
    xor     r8d, r8d                ; 当前段长
    xor     r9d, r9d                ; 最大段长
    mov     ecx, 0
.l:
    cmp     ecx, esi
    jge     .ld
    test    ecx, ecx
    jz      .first
    movsxd  rax, ecx
    mov     edx, [rdi + rax*4]
    cmp     edx, [rdi + rax*4 - 4]
    je      .same
    mov     r8d, 1
    jmp     .cm
.same:
    inc     r8d
    jmp     .cm
.first:
    mov     r8d, 1
.cm:
    cmp     r8d, r9d
    jle     .nx
    mov     r9d, r8d
.nx:
    inc     ecx
    jmp     .l
.ld:
    mov     eax, esi
    sub     eax, r9d                ; 其余元素个数
    cmp     r9d, eax
    jle     .even
    mov     edx, r9d
    sub     edx, eax
    mov     eax, edx
    ret
.even:
    mov     eax, esi
    and     eax, 1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

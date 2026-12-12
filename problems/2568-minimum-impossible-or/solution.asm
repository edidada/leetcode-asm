; LeetCode 2568. Minimum Impossible OR
; int minImpossibleOR(int* nums, int numsSize)
;
; 只需检查 2 的幂：某个 2^b 不在数组里，它就无法由其它元素按位或得到。

section .text
global minImpossibleOR
minImpossibleOR:
    mov     r8, rdi
    mov     r9d, esi
    xor     r10d, r10d              ; b
.bl:
    cmp     r10d, 31
    jge     .done
    mov     eax, 1
    mov     ecx, r10d
    shl     eax, cl                 ; 2^b
    xor     ecx, ecx
.f:
    cmp     ecx, r9d
    jge     .found
    movsxd  rdx, ecx
    cmp     [r8 + rdx*4], eax
    je      .next
    inc     ecx
    jmp     .f
.found:
    ret
.next:
    inc     r10d
    jmp     .bl
.done:
    mov     eax, 1
    mov     ecx, 30
    shl     eax, cl
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

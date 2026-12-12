; LeetCode 3927. Minimize Array Sum Using Divisible Replacements
; long long minArraySum(int *nums, int numsSize)
; 对每个元素，找数组里能整除它的最小值作为替换目标，全部累加。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text
global minArraySum
minArraySum:
    push    r12
    push    r13

    xor     r12, r12                ; 总和
    xor     ecx, ecx
.outer:
    cmp     ecx, esi
    jge     .done
    mov     r8d, [rdi + rcx*4]      ; 当前元素
    mov     r9d, r8d                ; 当前最优
    xor     r13d, r13d
.inner:
    cmp     r13d, esi
    jge     .add
    mov     r10d, [rdi + r13*4]
    cmp     r10d, r9d
    jge     .next
    mov     eax, r8d
    xor     edx, edx
    div     r10d
    test    edx, edx
    jnz     .next
    mov     r9d, r10d
.next:
    inc     r13d
    jmp     .inner
.add:
    movsxd  r10, r9d
    add     r12, r10
    inc     ecx
    jmp     .outer
.done:
    mov     rax, r12
    pop     r13
    pop     r12
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
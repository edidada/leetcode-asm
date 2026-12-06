; LeetCode 2161. Partition Array According to Given Pivot
; int *pivotArray(int *nums, int numsSize, int pivot, int *returnSize)
; 先统计小于、等于 pivot 的元素个数，再按“小于、等于、大于”三段填入结果。
; 每一段内部保持原数组中的相对顺序。

default rel

section .bss
align 4
pivot_result:
    resd 100000

section .text
global pivotArray
pivotArray:
    push    rbx
    mov     rbx, rcx                ; returnSize

    xor     r8d, r8d                ; 小于 pivot 的个数
    xor     r9d, r9d                ; 等于 pivot 的个数
    xor     eax, eax
.count:
    cmp     eax, esi
    jge     .place_init
    mov     r10d, dword [rdi + rax*4]
    cmp     r10d, edx
    jl      .less
    jg      .count_next
    inc     r9d
    jmp     .count_next
.less:
    inc     r8d
.count_next:
    inc     eax
    jmp     .count

.place_init:
    lea     r11, [rel pivot_result]
    xor     eax, eax                ; i
    xor     r10d, r10d              ; 小于段的写指针
    lea     ecx, [r8 + r9]          ; 大于段的写指针
.place:
    cmp     eax, esi
    jge     .done
    mov     r9d, dword [rdi + rax*4]
    cmp     r9d, edx
    jl      .put_less
    jg      .put_greater

    ; 等于 pivot
    mov     dword [r11 + r8*4], r9d
    inc     r8d
    jmp     .next
.put_less:
    mov     dword [r11 + r10*4], r9d
    inc     r10d
    jmp     .next
.put_greater:
    mov     dword [r11 + rcx*4], r9d
    inc     ecx
.next:
    inc     eax
    jmp     .place

.done:
    mov     dword [rbx], esi
    mov     rax, r11
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

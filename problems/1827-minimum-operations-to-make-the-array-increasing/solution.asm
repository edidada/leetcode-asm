; LeetCode 1827. Minimum Operations to Make the Array Increasing
; int minOperationsIncreasing(int *nums, int numsSize)
; 贪心：从左到右保证每个元素严格大于前一个；不足时把当前元素“抬高”到 prev + 1。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global minOperationsIncreasing
minOperationsIncreasing:
    xor     eax, eax                ; 总操作数
    mov     edx, dword [rdi]        ; 前一个有效值
    mov     ecx, 1

.loop:
    cmp     ecx, esi
    jge     .done
    mov     r8d, dword [rdi + rcx*4]
    cmp     r8d, edx
    jg      .already_bigger

    lea     r9d, [rdx + 1]          ; 需要达到的值
    sub     r9d, r8d                ; 需要增加的量
    add     eax, r9d
    inc     edx                     ; 更新前一个有效值
    jmp     .next

.already_bigger:
    mov     edx, r8d

.next:
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

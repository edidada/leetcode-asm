; LeetCode 1909. Remove One Element to Make the Array Strictly Increasing
; bool canBeIncreasing(int *nums, int numsSize)
; 最多删除一个元素。维护最后保留的两个值：
;   p1 = 最后一个保留值，p2 = 倒数第二个保留值。
; 遇到 nums[i] <= p1 时，贪心地优先删除 p1（当 nums[i] > p2 时），
; 否则删除 nums[i]；删除次数超过 1 即失败。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global canBeIncreasing
canBeIncreasing:
    cmp     esi, 2
    jl      .true
    mov     eax, dword [rdi]        ; p1 = nums[0]
    xor     r9d, r9d                ; 是否存在 p2
    xor     r10d, r10d              ; 删除次数
    mov     ecx, 1                  ; i

.loop:
    cmp     ecx, esi
    jge     .true
    mov     r8d, dword [rdi + rcx*4]
    cmp     r8d, eax
    jg      .accept
    inc     r10d
    cmp     r10d, 1
    jg      .false
    test    r9d, r9d
    jz      .keep_cur               ; 没有 p2，删除前一个元素
    cmp     r8d, edx
    jle     .drop_cur               ; nums[i] <= p2，只能删除 nums[i]
.keep_cur:
    mov     eax, r8d                ; 删除前一个元素，当前值成为最后保留值
    jmp     .next
.drop_cur:
    jmp     .next
.accept:
    mov     edx, eax                ; p2 = p1
    mov     eax, r8d                ; p1 = nums[i]
    mov     r9d, 1
.next:
    inc     ecx
    jmp     .loop

.true:
    mov     eax, 1
    ret
.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

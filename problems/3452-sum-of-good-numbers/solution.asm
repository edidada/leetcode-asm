; LeetCode 3452. Sum of Good Numbers
; int sumOfGoodNumbers(int *nums, int numsSize, int k)
; nums[i] 若大于所有存在的 nums[i-k] 与 nums[i+k]，则为好数字，累加。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k

default rel

section .text
global sumOfGoodNumbers
sumOfGoodNumbers:
    mov     r11d, edx               ; 保存 k
    xor     eax, eax                ; sum
    xor     ecx, ecx                ; i

.loop:
    cmp     ecx, esi
    jge     .done
    mov     r8d, dword [rdi + rcx*4] ; v = nums[i]

    mov     r9d, ecx
    sub     r9d, r11d               ; 左邻居下标
    js      .no_left
    cmp     r8d, dword [rdi + r9*4]
    jle     .next                   ; 不大于左邻居
.no_left:
    mov     r9d, ecx
    add     r9d, r11d               ; 右邻居下标
    cmp     r9d, esi
    jge     .good                   ; 没有右邻居
    cmp     r8d, dword [rdi + r9*4]
    jle     .next                   ; 不大于右邻居

.good:
    add     eax, r8d
.next:
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

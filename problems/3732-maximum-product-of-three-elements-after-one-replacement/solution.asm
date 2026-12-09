; LeetCode 3732. Maximum Product of Three Elements After One Replacement
; long long maxProduct(int *nums, int numsSize)
; 替换值可取 ±100000，等价于挑两个未被替换的元素 a、b，让 |a*b|*100000 最大（符号可用替换值调整）。
; 因此取绝对值最大的两个元素相乘再乘以 100000。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text
global maxProduct
maxProduct:
    xor     r10, r10                ; 最大绝对值
    xor     r11, r11                ; 次大绝对值
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .done
    movsxd  rax, dword [rdi + rcx*4]
    mov     r8, rax
    sar     r8, 63
    xor     rax, r8
    sub     rax, r8                 ; |nums[i]|
    cmp     rax, r10
    jle     .second
    mov     r11, r10
    mov     r10, rax
    jmp     .next
.second:
    cmp     rax, r11
    jle     .next
    mov     r11, rax
.next:
    inc     ecx
    jmp     .loop
.done:
    mov     rax, r10
    imul    rax, r11
    mov     r8, 100000
    imul    rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

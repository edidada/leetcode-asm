; LeetCode 4083. Minimum Deletions to Make Array Sharp
; int minDeletions(int *nums, int numsSize)
; a[i] XOR a[i+1] != 0 等价于相邻元素不相等；保留"每个相等连续段各一个"即可，答案 = n - 段数。
;
; System V AMD64 ABI: rdi = nums, esi = n

default rel

section .text
global minDeletions
minDeletions:
    test    esi, esi
    jz      .zero
    mov     r8d, 1                  ; 段数
    mov     ecx, 1
.loop:
    cmp     ecx, esi
    jge     .done
    movsxd  rax, ecx
    mov     edx, [rdi + rax*4]
    dec     eax
    cdqe
    cmp     edx, [rdi + rax*4]
    je      .next
    inc     r8d
.next:
    inc     ecx
    jmp     .loop
.done:
    mov     eax, esi
    sub     eax, r8d
    ret
.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
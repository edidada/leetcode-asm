; LeetCode 414. Third Maximum Number
; int thirdMax(int *nums, int numsSize)
; 维护前三大且互不相同的值；不足三个时返回最大值。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global thirdMax
thirdMax:
    mov     r11, 0x8000000000000000  ; sentinel = INT64_MIN
    mov     r8, r11                  ; top1
    mov     r9, r11                  ; top2
    mov     r10, r11                 ; top3
    xor     ecx, ecx

.loop:
    cmp     ecx, esi
    jge     .check
    movsxd  rax, dword [rdi + rcx*4]
    cmp     rax, r8
    je      .next
    cmp     rax, r9
    je      .next
    cmp     rax, r10
    je      .next

    cmp     rax, r8
    jle     .try2
    mov     r10, r9
    mov     r9, r8
    mov     r8, rax
    jmp     .next

.try2:
    cmp     rax, r9
    jle     .try3
    mov     r10, r9
    mov     r9, rax
    jmp     .next

.try3:
    cmp     rax, r10
    jle     .next
    mov     r10, rax

.next:
    inc     ecx
    jmp     .loop

.check:
    mov     rax, r10
    cmp     r10, r11
    jne     .done
    mov     rax, r8
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

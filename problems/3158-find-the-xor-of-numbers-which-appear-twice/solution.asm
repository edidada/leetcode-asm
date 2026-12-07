; LeetCode 3158. Find the XOR of Numbers Which Appear Twice
; int duplicateNumbersXOR(int *nums, int numsSize)
; 统计每个值出现的次数，把所有恰好出现两次的值异或起来。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global duplicateNumbersXOR
duplicateNumbersXOR:
    sub     rsp, 64
    mov     r8, rdi                 ; 保存 nums

    mov     rdi, rsp
    xor     eax, eax
    mov     ecx, 16
    rep stosd                       ; 清空 64 字节计数器

    xor     ecx, ecx
.count:
    cmp     ecx, esi
    jge     .scan
    mov     eax, dword [r8 + rcx*4]
    inc     byte [rsp + rax]
    inc     ecx
    jmp     .count

.scan:
    xor     eax, eax                ; result = 0
    xor     ecx, ecx
.scan_loop:
    cmp     ecx, 64
    jge     .done
    cmp     byte [rsp + rcx], 2
    jne     .next
    xor     eax, ecx
.next:
    inc     ecx
    jmp     .scan_loop

.done:
    add     rsp, 64
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

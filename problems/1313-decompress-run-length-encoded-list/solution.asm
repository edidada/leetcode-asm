; LeetCode 1313. Decompress Run-Length Encoded List
; int *decompressRLElist(int *nums, int numsSize, int *returnSize)
; nums 中每两个数为一组 (freq, val)，把 val 重复 freq 次写入结果。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

default rel

section .bss
align 4
decompress_buffer:
    resd 10000

section .text
global decompressRLElist
decompressRLElist:
    mov     r10, rdx                ; 保存 returnSize 指针
    lea     r8, [rel decompress_buffer]
    xor     eax, eax                ; 输出下标
    xor     ecx, ecx                ; 输入下标

.loop:
    cmp     ecx, esi
    jge     .done
    mov     edx, dword [rdi + rcx*4]        ; freq
    mov     r9d, dword [rdi + rcx*4 + 4]    ; val
.emit:
    test    edx, edx
    jz      .next
    mov     dword [r8 + rax*4], r9d
    inc     eax
    dec     edx
    jmp     .emit
.next:
    add     ecx, 2
    jmp     .loop

.done:
    mov     dword [r10], eax
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

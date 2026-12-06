; LeetCode 2216. Minimum Deletions to Make Array Beautiful
; int minDeletionBeauty(int *nums, int numsSize)
; 贪心：从左往右配对，若当前这对相等就删掉前一个（跳过它）；否则两个
; 一起保留并前进两格。最后若保留下来的个数是奇数，还要再删一个。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text
global minDeletionBeauty
minDeletionBeauty:
    xor     eax, eax                ; 删除数
    xor     ecx, ecx                ; i
.loop:
    lea     edx, [rcx + 1]
    cmp     edx, esi
    jge     .tail
    mov     r8d, dword [rdi + rcx*4]
    cmp     r8d, dword [rdi + rcx*4 + 4]
    jne     .keep_two
    inc     eax                     ; 相等：删掉前一个
    inc     ecx
    jmp     .loop
.keep_two:
    add     ecx, 2
    jmp     .loop
.tail:
    mov     edx, esi
    sub     edx, eax                ; 剩余长度
    test    edx, 1
    jz      .done
    inc     eax
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

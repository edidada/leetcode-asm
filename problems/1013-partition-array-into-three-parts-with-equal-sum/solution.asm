; LeetCode 1013. Partition Array Into Three Parts With Equal Sum
; bool canThreePartsEqualSum(int* arr, int arrSize)
;
; 总和必须能被 3 整除；然后贪心切出三段和为 target 的连续区间。

section .text
global canThreePartsEqualSum
canThreePartsEqualSum:
    xor     eax, eax
    xor     ecx, ecx
.s:
    cmp     ecx, esi
    jge     .sd
    movsxd  rdx, ecx
    add     eax, [rdi + rdx*4]
    inc     ecx
    jmp     .s
.sd:
    mov     r8d, 3
    cdq
    idiv    r8d
    test    edx, edx
    jz      .ok
    xor     eax, eax
    ret
.ok:
    mov     r8d, eax
    xor     r9d, r9d
    xor     r10d, r10d
    xor     ecx, ecx
.l:
    cmp     ecx, esi
    jge     .d
    movsxd  rdx, ecx
    add     r9d, [rdi + rdx*4]
    cmp     r9d, r8d
    jne     .n
    inc     r10d
    xor     r9d, r9d
.n:
    inc     ecx
    jmp     .l
.d:
    xor     eax, eax
    cmp     r10d, 3
    setge   al
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
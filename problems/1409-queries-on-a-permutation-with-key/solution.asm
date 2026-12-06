; LeetCode 1409. Queries on a Permutation With Key
; int *processQueries(int *queries, int queriesSize, int m, int *returnSize)
; 用数组模拟排列 1..m。对每个查询，线性查找其位置并记录，
; 然后把该元素移到数组最前面。
;
; System V AMD64 ABI:
;   rdi = queries, esi = queriesSize, edx = m, rcx = returnSize

default rel

section .bss
align 4
permutation_list:
    resd 1024
permutation_result:
    resd 1024

section .text
global processQueries
processQueries:
    mov     r10, rcx                ; returnSize
    lea     r8, [rel permutation_list]
    lea     r9, [rel permutation_result]

    ; 初始化 1..m
    xor     ecx, ecx
    mov     eax, 1
.init:
    cmp     ecx, edx
    jge     .init_done
    mov     dword [r8 + rcx*4], eax
    inc     eax
    inc     ecx
    jmp     .init

.init_done:
    xor     ecx, ecx                ; 查询下标
.qloop:
    cmp     ecx, esi
    jge     .done
    mov     r11d, dword [rdi + rcx*4]

    xor     eax, eax                ; 查找位置
.find:
    cmp     dword [r8 + rax*4], r11d
    je      .found
    inc     eax
    jmp     .find

.found:
    mov     dword [r9 + rcx*4], eax
    mov     edx, eax                ; 从位置 p 开始右移
.shift:
    test    edx, edx
    jz      .place
    mov     eax, dword [r8 + rdx*4 - 4]
    mov     dword [r8 + rdx*4], eax
    dec     edx
    jmp     .shift

.place:
    mov     dword [r8], r11d
    inc     ecx
    jmp     .qloop

.done:
    mov     dword [r10], esi
    mov     rax, r9
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

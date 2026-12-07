; LeetCode 3152. Special Array II
; bool *isArraySpecial(int *nums, int numsSize, int **queries,
;                      int queriesSize, int *queriesColSize, int *returnSize)
; 前缀和记录相邻同奇偶（即“不特殊”）的位置数量。
; 子数组 [l, r] 特殊当且仅当前缀和之差为 0。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = queries,
;                      ecx = queriesSize, r8 = queriesColSize, r9 = returnSize

default rel

section .bss
align 4
sa_pref:
    resd 100005
sa_res:
    resb 100005

section .text
global isArraySpecial
isArraySpecial:
    push    rbx
    mov     ebx, ecx                ; queriesSize
    lea     r10, [rel sa_pref]
    mov     dword [r10], 0
    mov     eax, 1
.pref:
    cmp     eax, esi
    jge     .pref_done
    mov     r11d, dword [rdi + rax*4]
    mov     r8d, dword [rdi + rax*4 - 4]
    xor     r8d, r11d
    and     r8d, 1                  ; 奇偶性不同则为 1
    xor     r8d, 1                  ; 取反：同奇偶为 1
    mov     r11d, dword [r10 + rax*4 - 4]
    add     r11d, r8d
    mov     dword [r10 + rax*4], r11d
    inc     eax
    jmp     .pref
.pref_done:
    mov     dword [r9], ebx         ; *returnSize = queriesSize
    lea     r11, [rel sa_res]
    xor     eax, eax
.qloop:
    cmp     eax, ebx
    jge     .done
    mov     r8, qword [rdx + rax*8]
    mov     esi, dword [r8 + 4]     ; r
    mov     edi, dword [r10 + rsi*4]
    mov     ecx, dword [r8]         ; l
    cmp     edi, dword [r10 + rcx*4]
    jne     .zero
    mov     byte [r11 + rax], 1
    jmp     .next
.zero:
    mov     byte [r11 + rax], 0
.next:
    inc     eax
    jmp     .qloop
.done:
    mov     rax, r11
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

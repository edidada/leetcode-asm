; LeetCode 3159. Find Occurrences of an Element in an Array
; int *occurrencesOfElement(int *nums, int numsSize, int *queries,
;                           int queriesSize, int x, int *returnSize)
; 先记录 x 每次出现的下标，然后对每个查询 q：
; 若 q 不超过出现次数，答案为第 q 次出现的下标，否则为 -1。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = queries,
;                      ecx = queriesSize, r8d = x, r9 = returnSize

default rel

section .bss
align 4
oe_pos:
    resd 100005
oe_res:
    resd 100005

section .text
global occurrencesOfElement
occurrencesOfElement:
    lea     r10, [rel oe_pos]
    xor     eax, eax                ; 出现次数
    xor     r11d, r11d              ; i
.scan:
    cmp     r11d, esi
    jge     .scan_done
    cmp     dword [rdi + r11*4], r8d
    jne     .next
    mov     dword [r10 + rax*4], r11d
    inc     eax
.next:
    inc     r11d
    jmp     .scan
.scan_done:
    mov     dword [r9], ecx         ; *returnSize = queriesSize
    lea     r8, [rel oe_res]
    xor     r11d, r11d              ; i
.ql:
    cmp     r11d, ecx
    jge     .done
    mov     esi, dword [rdx + r11*4] ; 第 q 次出现（queries 为 int 数组）
    cmp     esi, eax
    ja      .miss
    mov     esi, dword [r10 + rsi*4 - 4]
    mov     dword [r8 + r11*4], esi
    jmp     .qnext
.miss:
    mov     dword [r8 + r11*4], -1
.qnext:
    inc     r11d
    jmp     .ql
.done:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

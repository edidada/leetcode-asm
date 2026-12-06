; LeetCode 1764. Form Array by Concatenating Subarrays of Another Array
; bool canChoose(int **groups, int groupsSize, int *groupsColSize,
;                int *nums, int numsSize)
; 贪心：按顺序为每个 group 在 nums 中从当前位置向后寻找第一处完全匹配的连续片段，
; 找到后把扫描位置移到片段末尾。某个 group 找不到匹配则返回 false。
;
; System V AMD64 ABI: rdi = groups, esi = groupsSize, rdx = groupsColSize,
;                     rcx = nums, r8d = numsSize

default rel

section .text
global canChoose
canChoose:
    push    rbx
    push    r12
    push    r13
    push    r14
    mov     r14, rcx                ; nums
    xor     r9d, r9d                ; nums 中的扫描位置
    xor     r10d, r10d              ; group 下标

.outer:
    cmp     r10d, esi
    jge     .true
    mov     r11, qword [rdi + r10*8] ; group 基址
    mov     ebx, dword [rdx + r10*4] ; group 长度
    mov     r12d, r9d                ; 尝试匹配的起点

.search:
    mov     eax, r12d
    add     eax, ebx
    cmp     eax, r8d
    jg      .false
    xor     ecx, ecx
.cmp:
    cmp     ecx, ebx
    jge     .found
    mov     eax, dword [r11 + rcx*4]
    mov     r13d, r12d
    add     r13d, ecx
    cmp     eax, dword [r14 + r13*4]
    jne     .next_start
    inc     ecx
    jmp     .cmp
.next_start:
    inc     r12d
    jmp     .search

.found:
    mov     r9d, r12d
    add     r9d, ebx
    inc     r10d
    jmp     .outer

.true:
    mov     eax, 1
    jmp     .ret
.false:
    xor     eax, eax
.ret:
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

; LeetCode 45. Jump Game II
; int jump(int *nums, int numsSize)
;
; 贪心按「层」推进：farthest 记录当前层能到达的最远下标，
; 走到本层右端点 curEnd 时层数 +1 并把 curEnd 更新为 farthest。
; 只需扫到倒数第二个元素。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text

global jump
jump:
    mov     eax, esi
    dec     eax                     ; n-1
    xor     r8d, r8d                ; jumps
    xor     r9d, r9d                ; curEnd
    xor     r10d, r10d              ; farthest
    xor     ecx, ecx                ; i
.loop:
    cmp     ecx, eax
    jge     .done
    mov     edx, dword [rdi + rcx*4]
    add     edx, ecx
    cmp     edx, r10d
    jle     .no_update
    mov     r10d, edx
.no_update:
    cmp     ecx, r9d
    jne     .next
    inc     r8d
    mov     r9d, r10d
.next:
    inc     ecx
    jmp     .loop
.done:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

; LeetCode 1752. Check if Array Is Sorted and Rotated
; bool check(int *nums, int numsSize)
; 统计满足 nums[i] > nums[(i+1) % n] 的位置个数，不超过 1 即为有序且轮转。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax (0/1)

default rel

section .text
global check
check:
    xor     eax, eax                ; descent count
    xor     ecx, ecx                ; i = 0
    cmp     esi, 1
    jle     .done

.loop:
    cmp     ecx, esi
    jge     .done
    mov     r8d, dword [rdi + rcx*4]
    lea     r9d, [rcx + 1]
    cmp     r9d, esi
    jl      .have_next
    xor     r9d, r9d                ; wrap to index 0
.have_next:
    mov     r10d, dword [rdi + r9*4]
    cmp     r8d, r10d
    jle     .next
    inc     eax
.next:
    inc     ecx
    jmp     .loop

.done:
    cmp     eax, 1
    setle   al
    movzx   eax, al
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

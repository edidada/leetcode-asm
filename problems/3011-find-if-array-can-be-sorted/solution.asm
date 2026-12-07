; LeetCode 3011. Find if Array Can Be Sorted
; bool canSortArray(int *nums, int numsSize)
; 只有 popcount 相同的相邻元素才能交换，因此按 popcount 分成连续组，
; 每组内部可以任意排序；检查组间是否满足前一组的最大值 <= 后一组的最小值。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global canSortArray
canSortArray:
    push    rbx
    push    r12
    push    r13
    mov     r12d, esi               ; n
    mov     r13d, 0x80000000        ; 上一组的最大值
    xor     ecx, ecx                ; 下标

.group_loop:
    cmp     ecx, r12d
    jge     .success
    mov     eax, dword [rdi + rcx*4]
    mov     ebx, eax
    xor     r8d, r8d                ; 当前组 popcount
.pc:
    test    ebx, ebx
    jz      .pc_done
    lea     edx, [rbx - 1]
    and     ebx, edx
    inc     r8d
    jmp     .pc
.pc_done:
    mov     r9d, 0x7fffffff         ; 组内最小值
    mov     r10d, 0x80000000        ; 组内最大值

.group:
    cmp     ecx, r12d
    jge     .group_end
    mov     eax, dword [rdi + rcx*4]
    mov     ebx, eax
    xor     edx, edx
.pc2:
    test    ebx, ebx
    jz      .pc2_done
    lea     r11d, [rbx - 1]
    and     ebx, r11d
    inc     edx
    jmp     .pc2
.pc2_done:
    cmp     edx, r8d
    jne     .group_end
    cmp     eax, r9d
    jge     .check_max
    mov     r9d, eax
.check_max:
    cmp     eax, r10d
    jle     .next_in_group
    mov     r10d, eax
.next_in_group:
    inc     ecx
    jmp     .group

.group_end:
    cmp     r9d, r13d
    jl      .fail
    mov     r13d, r10d
    jmp     .group_loop

.success:
    mov     eax, 1
    jmp     .ret
.fail:
    xor     eax, eax
.ret:
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

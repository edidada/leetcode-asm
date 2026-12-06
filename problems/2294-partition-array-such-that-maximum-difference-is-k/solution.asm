; LeetCode 2294. Partition Array Such That Maximum Difference Is K
; int partitionArray(int *nums, int numsSize, int k)
; 先排序。为了让组数最少，每一组应尽量包含更多元素。
; 从当前最小值开始，把所有不超过 最小值 + k 的元素都放进同一组，
; 然后从下一个未分组元素继续，统计组数。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, 返回值 eax

default rel

section .bss
align 4
partition_buf:
    resd 100000

section .text
global partitionArray
partitionArray:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, esi                   ; n
    mov     r13d, edx                   ; k
    lea     rbx, [rel partition_buf]

    xor     ecx, ecx
.copy:
    cmp     ecx, r12d
    jge     .sort
    mov     eax, dword [rdi + rcx*4]
    mov     dword [rbx + rcx*4], eax
    inc     ecx
    jmp     .copy

.sort:
    mov     rdi, rbx
    mov     esi, r12d
    call    partition_sort

    xor     r14d, r14d                  ; i = 0
    xor     r15d, r15d                  ; 组数
.group_loop:
    cmp     r14d, r12d
    jge     .done
    inc     r15d
    mov     eax, dword [rbx + r14*4]    ; 当前组最小值
    lea     ecx, [r14 + 1]
.extend:
    cmp     ecx, r12d
    jge     .set_next
    mov     edx, dword [rbx + rcx*4]
    sub     edx, eax
    cmp     edx, r13d
    jg      .set_next
    inc     ecx
    jmp     .extend
.set_next:
    mov     r14d, ecx
    jmp     .group_loop

.done:
    mov     eax, r15d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; partition_sort(int *a, int n) —— 原地堆排序（升序）
partition_sort:
    cmp     esi, 2
    jl      .ret
    push    rbx
    push    r12
    push    r13
    mov     rbx, rdi
    mov     r12d, esi

    mov     r13d, esi
    shr     r13d, 1
    dec     r13d
.build:
    mov     rdi, rbx
    mov     esi, r13d
    mov     edx, r12d
    call    partition_sift
    dec     r13d
    jns     .build

    mov     r13d, r12d
    dec     r13d
.extract:
    mov     eax, dword [rbx]
    mov     ecx, dword [rbx + r13*4]
    mov     dword [rbx], ecx
    mov     dword [rbx + r13*4], eax
    mov     rdi, rbx
    xor     esi, esi
    mov     edx, r13d
    call    partition_sift
    dec     r13d
    jnz     .extract

    pop     r13
    pop     r12
    pop     rbx
.ret:
    ret

; partition_sift(int *a, int start, int end)，end 为开区间
partition_sift:
    mov     eax, esi
    mov     r8d, dword [rdi + rax*4]
.loop:
    lea     ecx, [rax*2 + 1]
    cmp     ecx, edx
    jge     .place
    lea     r9d, [rcx + 1]
    cmp     r9d, edx
    jge     .no_right
    mov     r10d, dword [rdi + rcx*4]
    mov     r11d, dword [rdi + r9*4]
    cmp     r11d, r10d
    jle     .no_right
    mov     ecx, r9d
.no_right:
    mov     r9d, dword [rdi + rcx*4]
    cmp     r8d, r9d
    jge     .place
    mov     dword [rdi + rax*4], r9d
    mov     eax, ecx
    jmp     .loop
.place:
    mov     dword [rdi + rax*4], r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

; LeetCode 1814. Count Nice Pairs in an Array
; int countNicePairs(int *nums, int numsSize)
; 对每个 nums[i] 计算 key = nums[i] - reverse(nums[i])，
; 相同 key 的元素两两组成 nice pair。排序后统计相同 key 的组内组合数。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .bss
align 4
nice_keys:
    resd 100000

section .text
global countNicePairs
countNicePairs:
    cmp     esi, 2
    jl      .zero
    push    rbx
    push    r12
    push    r13
    push    r14
    mov     r12d, esi               ; n
    mov     r13, rdi                ; nums
    lea     r14, [rel nice_keys]

    xor     ebx, ebx
.build:
    cmp     ebx, r12d
    jge     .sorted
    mov     edi, [r13 + rbx*4]
    call    reverse_int
    mov     ecx, [r13 + rbx*4]
    sub     ecx, eax
    mov     [r14 + rbx*4], ecx
    inc     ebx
    jmp     .build

.sorted:
    mov     rdi, r14
    mov     esi, r12d
    call    heap_sort_i32

    xor     r9, r9                  ; 总对数（64 位）
    mov     r10d, 1                 ; 当前相同 key 的连续长度
    mov     r8d, 1
.count:
    cmp     r8d, r12d
    jge     .close_final
    mov     eax, [r14 + r8*4]
    cmp     eax, [r14 + r8*4 - 4]
    je      .same
    ; 关闭上一段
    mov     eax, r10d
    dec     eax
    mov     ecx, r10d
    imul    rax, rcx
    shr     rax, 1
    add     r9, rax
    mov     r10d, 1
    jmp     .next
.same:
    inc     r10d
.next:
    inc     r8d
    jmp     .count

.close_final:
    mov     eax, r10d
    dec     eax
    mov     ecx, r10d
    imul    rax, rcx
    shr     rax, 1
    add     r9, rax

    mov     rax, r9
    xor     edx, edx
    mov     rcx, 1000000007
    div     rcx
    mov     eax, edx

    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

.zero:
    xor     eax, eax
    ret

; int reverse_int(int x)
reverse_int:
    xor     r9d, r9d
    mov     eax, edi
.loop:
    test    eax, eax
    jz      .done
    imul    r9d, r9d, 10
    xor     edx, edx
    mov     ecx, 10
    div     ecx
    add     r9d, edx
    jmp     .loop
.done:
    mov     eax, r9d
    ret

; void heap_sort_i32(int *a, int n)
heap_sort_i32:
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
    call    sift_down_i32
    dec     r13d
    jns     .build

    mov     r13d, r12d
    dec     r13d
.extract:
    mov     eax, [rbx]
    mov     ecx, [rbx + r13*4]
    mov     [rbx], ecx
    mov     [rbx + r13*4], eax
    mov     rdi, rbx
    xor     esi, esi
    mov     edx, r13d
    call    sift_down_i32
    dec     r13d
    jnz     .extract

    pop     r13
    pop     r12
    pop     rbx
.ret:
    ret

; void sift_down_i32(int *a, int start, int end)  end 为开区间
sift_down_i32:
    mov     eax, esi
    mov     r8d, [rdi + rax*4]
.loop:
    lea     ecx, [rax*2 + 1]
    cmp     ecx, edx
    jge     .place
    lea     r9d, [rcx + 1]
    cmp     r9d, edx
    jge     .no_right
    mov     r10d, [rdi + rcx*4]
    mov     r11d, [rdi + r9*4]
    cmp     r11d, r10d
    jle     .no_right
    mov     ecx, r9d
.no_right:
    mov     r9d, [rdi + rcx*4]
    cmp     r8d, r9d
    jge     .place
    mov     [rdi + rax*4], r9d
    mov     eax, ecx
    jmp     .loop
.place:
    mov     [rdi + rax*4], r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

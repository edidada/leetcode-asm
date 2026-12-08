; LeetCode 3346. Maximum Frequency of an Element After Performing Operations I
; int maxFrequency(int *nums, int numsSize, int k, int numOperations)
; 一次操作可以把某个下标加上 [-k,k] 中的任意整数，且每个下标最多操作一次。
; 对目标值 v，能变成 v 的元素区间为 [v-k, v+k]，其中本来等于 v 的元素
; 不需要操作。因此频率 = cnt[v] + min(区间内其他元素数, numOperations)。
; 最优 v 只需检查每个 nums[i]-k、nums[i]、nums[i]+k（排序后二分计数）。
;
; System V AMD64 ABI: rdi = nums, esi = n, edx = k, ecx = numOperations

default rel

; 对候选目标值 v（r9）计算频率并更新 r15d
%macro EVAL 0
    lea     rdx, [r9 + r13]         ; v + k
    mov     rdi, rbx
    mov     esi, r12d
    call    ub
    mov     r10d, eax

    mov     rdx, r9
    sub     rdx, r13                ; v - k
    mov     rdi, rbx
    mov     esi, r12d
    call    lb
    sub     r10d, eax               ; s = 区间内元素数

    mov     rdi, rbx
    mov     esi, r12d
    mov     rdx, r9
    call    ub
    mov     r11d, eax
    mov     rdi, rbx
    mov     esi, r12d
    mov     rdx, r9
    call    lb
    sub     r11d, eax               ; c = cnt[v]

    mov     eax, r10d
    sub     eax, r11d               ; 可调整的其他元素数
    cmp     eax, r14d
    jle     %%no_cap
    mov     eax, r14d
%%no_cap:
    add     eax, r11d
    cmp     eax, r15d
    jle     %%skip
    mov     r15d, eax
%%skip:
%endmacro

section .bss
align 4
mf_arr:
    resd 100000

section .text
global maxFrequency
maxFrequency:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, esi               ; n
    movsxd  r13, edx                ; k
    mov     r14d, ecx               ; numOperations
    mov     rbp, rdi                ; 原数组
    lea     rbx, [rel mf_arr]

    ; 清空静态数组
    mov     rdi, rbx
    xor     eax, eax
    mov     ecx, 100000
    rep stosd

    ; 复制到静态数组
    mov     rsi, rbp
    mov     rdi, rbx
    mov     ecx, r12d
    rep movsd

    ; 堆排序（升序）
    cmp     r12d, 2
    jl      .sorted
    mov     ebp, r12d
    shr     ebp, 1
    dec     ebp
.build:
    mov     rdi, rbx
    mov     esi, ebp
    mov     edx, r12d
    call    sift_int
    dec     ebp
    jns     .build

    mov     ebp, r12d
    dec     ebp
.extract:
    mov     eax, dword [rbx]
    mov     ecx, dword [rbx + rbp*4]
    mov     dword [rbx], ecx
    mov     dword [rbx + rbp*4], eax
    mov     rdi, rbx
    xor     esi, esi
    mov     edx, ebp
    call    sift_int
    dec     ebp
    jnz     .extract

.sorted:
    xor     ebp, ebp                ; i
    xor     r15d, r15d              ; answer
.loop:
    cmp     ebp, r12d
    jge     .done

    movsxd  r9, dword [rbx + rbp*4]
    sub     r9, r13
    EVAL

    movsxd  r9, dword [rbx + rbp*4]
    EVAL

    movsxd  r9, dword [rbx + rbp*4]
    add     r9, r13
    EVAL

    inc     ebp
    jmp     .loop

.done:
    mov     eax, r15d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; int lb(int *a, int n, long long key)：第一个 >= key 的下标
lb:
    push    r9
    xor     eax, eax
    mov     ecx, esi
.l:
    cmp     eax, ecx
    jge     .d
    mov     r8d, eax
    add     r8d, ecx
    shr     r8d, 1
    movsxd  r9, dword [rdi + r8*4]
    cmp     r9, rdx
    jl      .right
    mov     ecx, r8d
    jmp     .l
.right:
    lea     eax, [r8 + 1]
    jmp     .l
.d:
    pop     r9
    ret

; int ub(int *a, int n, long long key)：第一个 > key 的下标
ub:
    push    r9
    xor     eax, eax
    mov     ecx, esi
.l:
    cmp     eax, ecx
    jge     .d
    mov     r8d, eax
    add     r8d, ecx
    shr     r8d, 1
    movsxd  r9, dword [rdi + r8*4]
    cmp     r9, rdx
    jle     .right
    mov     ecx, r8d
    jmp     .l
.right:
    lea     eax, [r8 + 1]
    jmp     .l
.d:
    pop     r9
    ret

; void sift_int(int *a, int start, int end)：end 为开区间
sift_int:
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

; LeetCode 3371. Identify the Largest Outlier in an Array
; int getLargestOutlier(int *nums, int numsSize)
; 数组总和为 total。若候选元素 x 是 outlier，则剩余元素之和为 total-x，
; 它必须等于 2*y，其中 y 是“和元素”。因此 total-x 必须为偶数，且
; 剩余的 y 必须存在。排序后二分统计 y 的个数即可。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .bss
align 4
lo_arr:
    resd 100000

section .text
global getLargestOutlier
getLargestOutlier:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n

    ; total
    xor     r14d, r14d
    xor     ecx, ecx
.sum:
    cmp     ecx, r13d
    jge     .sum_done
    movsxd  rax, dword [r12 + rcx*4]
    add     r14, rax
    inc     ecx
    jmp     .sum
.sum_done:

    lea     rbx, [rel lo_arr]
    mov     rdi, rbx
    xor     eax, eax
    mov     ecx, 100000
    rep stosd

    mov     rsi, r12
    mov     rdi, rbx
    mov     ecx, r13d
    rep movsd

    ; 堆排序（升序）
    cmp     r13d, 2
    jl      .sorted
    mov     ebp, r13d
    shr     ebp, 1
    dec     ebp
.build:
    mov     rdi, rbx
    mov     esi, ebp
    mov     edx, r13d
    call    sift_int
    dec     ebp
    jns     .build

    mov     ebp, r13d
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
    mov     r15, -1000000000000000000 ; answer
    xor     ebp, ebp                ; i
.loop:
    cmp     ebp, r13d
    jge     .done

    movsxd  rdx, dword [rbx + rbp*4]  ; x
    mov     rax, r14
    sub     rax, rdx                ; t = total - x
    test    al, 1
    jnz     .next

    mov     r12, rax
    sar     r12, 1                  ; y = t / 2

    mov     rdi, rbx
    mov     esi, r13d
    mov     rdx, r12
    call    lb
    mov     r10d, eax               ; lower bound

    mov     rdi, rbx
    mov     esi, r13d
    mov     rdx, r12
    call    ub
    sub     eax, r10d               ; count[y]
    test    eax, eax
    jz      .next

    movsxd  rdx, dword [rbx + rbp*4]  ; 重新取 x
    cmp     r12, rdx
    jne     .valid
    cmp     eax, 2
    jl      .next

.valid:
    cmp     rdx, r15
    cmovg   r15, rdx

.next:
    inc     ebp
    jmp     .loop

.done:
    mov     rax, r15
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; 第一个 >= key 的下标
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

; 第一个 > key 的下标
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

; 升序堆排序的 sift down，end 为开区间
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

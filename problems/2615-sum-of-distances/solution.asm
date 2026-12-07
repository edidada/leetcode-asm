; LeetCode 2615. Sum of Distances
; long long *distance(int *nums, int numsSize, int *returnSize)
; 把下标按 (nums 值, 下标) 排序，同值下标连续成组；
; 组内用下标前缀和计算每个位置的左右距离之和。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize，返回值 rax

default rel

section .bss
align 8
di_keys: resq 100001
di_pre:  resq 100001
di_res:  resq 100001

section .text
global distance
distance:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    mov     dword [rdx], esi        ; *returnSize = n

    ; key = (long long)nums[i] << 20 | i
    lea     rbx, [rel di_keys]
    xor     ecx, ecx
.build:
    cmp     ecx, r13d
    jge     .sort
    movsxd  rax, dword [r12 + rcx*4]
    shl     rax, 20
    add     rax, rcx
    mov     qword [rbx + rcx*8], rax
    inc     ecx
    jmp     .build

.sort:
    mov     rdi, rbx
    mov     esi, r13d
    call    di_sort64

    lea     rbp, [rel di_pre]
    lea     r14, [rel di_res]
    xor     r15d, r15d              ; 组起点 s

.group:
    cmp     r15d, r13d
    jge     .done

    mov     rax, qword [rbx + r15*8]
    sar     rax, 20
    mov     r10, rax                ; 当前组的值

    ; 找组终点 e
    mov     ecx, r15d
.find_end:
    inc     ecx
    cmp     ecx, r13d
    jge     .end_found
    mov     rax, qword [rbx + rcx*8]
    sar     rax, 20
    cmp     rax, r10
    je      .find_end

.end_found:
    ; 组内下标前缀和
    xor     eax, eax
    mov     edx, r15d
.prefix:
    cmp     edx, ecx
    jge     .prefix_done
    mov     rdi, qword [rbx + rdx*8]
    and     rdi, 0xfffff
    add     rax, rdi
    mov     qword [rbp + rdx*8], rax
    inc     edx
    jmp     .prefix

.prefix_done:
    mov     r11, rax                ; 组内下标总和
    mov     edx, r15d
.each:
    cmp     edx, ecx
    jge     .next_group

    mov     r8, qword [rbx + rdx*8]
    and     r8, 0xfffff             ; 原始下标

    ; 左侧：idx * leftCount - leftSum
    mov     r9d, edx
    sub     r9d, r15d
    xor     r10, r10
    cmp     edx, r15d
    je      .no_left
    mov     r10, qword [rbp + rdx*8 - 8]
.no_left:
    mov     rax, r8
    imul    rax, r9
    sub     rax, r10

    ; 右侧：rightSum - idx * rightCount
    mov     r9d, ecx
    dec     r9d
    sub     r9d, edx
    mov     r10, r11
    sub     r10, qword [rbp + rdx*8]
    add     rax, r10
    mov     r10, r8
    imul    r10, r9
    sub     rax, r10

    mov     qword [r14 + r8*8], rax
    inc     edx
    jmp     .each

.next_group:
    mov     r15d, ecx
    jmp     .group

.done:
    mov     rax, r14
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; void di_sort64(long long *a, int n) —— 升序堆排序
di_sort64:
    push    rbx
    push    r12
    push    r13
    push    r14
    sub     rsp, 8
    mov     rbx, rdi
    mov     r12d, esi

    mov     ecx, r12d
    shr     ecx, 1
    dec     ecx
.build:
    cmp     ecx, 0
    jl      .build_done
    mov     r14d, ecx
    mov     rdi, rbx
    mov     esi, ecx
    mov     edx, r12d
    call    di_sift64
    mov     ecx, r14d
    dec     ecx
    jmp     .build
.build_done:
    mov     r13d, r12d
    dec     r13d
.extract:
    cmp     r13d, 0
    jle     .done
    mov     rax, qword [rbx]
    mov     rcx, qword [rbx + r13*8]
    mov     qword [rbx], rcx
    mov     qword [rbx + r13*8], rax
    mov     rdi, rbx
    xor     esi, esi
    mov     edx, r13d
    call    di_sift64
    dec     r13d
    jmp     .extract
.done:
    add     rsp, 8
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; void di_sift64(long long *a, int start, int end)
di_sift64:
    mov     eax, esi
    mov     r8, qword [rdi + rax*8]
.loop:
    lea     ecx, [rax*2 + 1]
    cmp     ecx, edx
    jge     .place
    lea     r9d, [rcx + 1]
    cmp     r9d, edx
    jge     .no_right
    mov     r10, qword [rdi + rcx*8]
    mov     r11, qword [rdi + r9*8]
    cmp     r11, r10
    jle     .no_right
    mov     ecx, r9d
.no_right:
    mov     r9, qword [rdi + rcx*8]
    cmp     r8, r9
    jge     .place
    mov     qword [rdi + rax*8], r9
    mov     eax, ecx
    jmp     .loop
.place:
    mov     qword [rdi + rax*8], r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

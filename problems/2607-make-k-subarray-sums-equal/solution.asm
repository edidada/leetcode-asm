; LeetCode 2607. Make K-Subarray Sums Equal
; long long makeSubKSumEqual(int *arr, int arrSize, int k)
; 下标相差 k 的元素属于同一组（互达），每组最终必须相等。
; 组数 g = gcd(n, k)，每组取中位数时绝对差之和最小。
;
; System V AMD64 ABI: rdi = arr, esi = arrSize, edx = k，返回值 rax

default rel

section .bss
align 8
mk_tmp: resd 100001

section .text
global makeSubKSumEqual
makeSubKSumEqual:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12, rdi                ; arr
    mov     r13d, esi               ; n
    mov     ecx, edx                ; k

    ; g = gcd(n, k)
    mov     eax, r13d
.gcd:
    test    ecx, ecx
    jz      .gcd_done
    xor     edx, edx
    div     ecx
    mov     eax, ecx
    mov     ecx, edx
    jmp     .gcd
.gcd_done:
    mov     r14d, eax               ; g

    lea     rbx, [rel mk_tmp]
    xor     ebp, ebp                ; 总代价（64 位）
    xor     r15d, r15d              ; 组编号 r

.group:
    cmp     r15d, r14d
    jge     .done

    ; 收集 arr[r], arr[r+g], ...
    xor     r10d, r10d              ; j
    mov     r11d, r15d              ; 下标
.copy:
    cmp     r11d, r13d
    jge     .sort
    mov     eax, dword [r12 + r11*4]
    mov     dword [rbx + r10*4], eax
    inc     r10d
    add     r11d, r14d
    jmp     .copy

.sort:
    mov     rdi, rbx
    mov     esi, r10d
    call    mk_heap_sort

    ; 重新计算组大小 m = (n - 1 - r) / g + 1
    mov     eax, r13d
    dec     eax
    sub     eax, r15d
    xor     edx, edx
    div     r14d
    inc     eax
    mov     r11d, eax               ; m

    mov     eax, r11d
    shr     eax, 1
    mov     r8d, dword [rbx + rax*4] ; 中位数

    xor     ecx, ecx
.sum:
    cmp     ecx, r11d
    jge     .next_group
    mov     eax, dword [rbx + rcx*4]
    sub     eax, r8d
    movsxd  rax, eax
    test    rax, rax
    jns     .abs_ok
    neg     rax
.abs_ok:
    add     rbp, rax
    inc     ecx
    jmp     .sum

.next_group:
    inc     r15d
    jmp     .group

.done:
    mov     rax, rbp
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; void mk_heap_sort(int *a, int n) —— 升序堆排序
mk_heap_sort:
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
    call    mk_sift
    mov     ecx, r14d
    dec     ecx
    jmp     .build
.build_done:
    mov     r13d, r12d
    dec     r13d
.extract:
    cmp     r13d, 0
    jle     .done
    mov     eax, dword [rbx]
    mov     ecx, dword [rbx + r13*4]
    mov     dword [rbx], ecx
    mov     dword [rbx + r13*4], eax
    mov     rdi, rbx
    xor     esi, esi
    mov     edx, r13d
    call    mk_sift
    dec     r13d
    jmp     .extract
.done:
    add     rsp, 8
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; void mk_sift(int *a, int start, int end)，end 为开区间
mk_sift:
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

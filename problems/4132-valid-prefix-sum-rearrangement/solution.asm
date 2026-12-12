; LeetCode 4132. Valid Prefix Sum Rearrangement
; int *rearrangeArray(int *nums, int numsSize, long long k, int *returnSize)
;
; 思路：排序后只有「第一个 >= k 的前缀」可能出问题。
;   total == k          -> 无解（整串前缀和必为 k）
;   第一个 >= k 的前缀 > k（或不存在） -> 升序即可
;   前缀恰为 k：把该位置之后第一个更大的元素提上来，跨过 k 时严格大于；
;               若后面没有更大的元素（尾部全等于 v），把最小元素移到末尾；
;               若最小元素也等于 v（全数组相同），无解。
;
; System V AMD64 ABI: rdi = nums, esi = n, rdx = k, rcx = returnSize

default rel

extern qsort

%define MAXN 100000

section .bss
align 8
buf: resd MAXN
out: resd MAXN

section .text

; int cmp_int(const void *a, const void *b)
cmp_int:
    mov     eax, dword [rdi]
    mov     ecx, dword [rsi]
    cmp     eax, ecx
    jl      .less
    jg      .greater
    xor     eax, eax
    ret
.less:
    mov     eax, -1
    ret
.greater:
    mov     eax, 1
    ret

global rearrangeArray
rearrangeArray:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi                ; nums
    mov     r12d, esi               ; n
    mov     r13, rdx                ; k
    mov     r14, rcx                ; returnSize

    ; 拷贝到 buf 后排序，避免修改调用方数组
    lea     rdi, [rel buf]
    xor     eax, eax
.copy:
    cmp     eax, r12d
    jge     .copy_done
    movsxd  rcx, eax
    mov     edx, dword [rbx + rcx*4]
    mov     dword [rdi + rcx*4], edx
    inc     eax
    jmp     .copy
.copy_done:

    lea     rdi, [rel buf]
    mov     esi, r12d
    mov     edx, 4
    lea     rcx, [rel cmp_int]
    call    qsort wrt ..plt

    lea     rsi, [rel buf]

    ; total
    xor     eax, eax
    xor     r15, r15
.sum:
    cmp     eax, r12d
    jge     .sum_done
    movsxd  rcx, eax
    movsxd  rdx, dword [rsi + rcx*4]
    add     r15, rdx
    inc     eax
    jmp     .sum
.sum_done:
    cmp     r15, r13
    je      .impossible

    ; 第一个前缀 >= k
    xor     eax, eax
    xor     r8, r8
    mov     r9d, -1
.scan:
    cmp     eax, r12d
    jge     .scan_done
    movsxd  rcx, eax
    movsxd  rdx, dword [rsi + rcx*4]
    add     r8, rdx
    cmp     r8, r13
    jl      .scan_next
    mov     r9d, eax
    jmp     .scan_done
.scan_next:
    inc     eax
    jmp     .scan
.scan_done:
    cmp     r9d, -1
    je      .sorted_ok
    cmp     r8, r13
    jg      .sorted_ok

    ; 前缀恰为 k（位置 r9d）
    movsxd  rcx, r9d
    mov     edx, dword [rsi + rcx*4]    ; v = buf[i]
    mov     eax, r9d
    inc     eax
.find_j:
    cmp     eax, r12d
    jge     .no_greater
    movsxd  r10, eax
    cmp     dword [rsi + r10*4], edx
    jg      .found_j
    inc     eax
    jmp     .find_j

.found_j:
    lea     rdi, [rel out]
    xor     ebp, ebp                    ; 输出个数
    xor     r10d, r10d
.pre:
    cmp     r10d, r9d
    jge     .pre_done
    movsxd  r11, r10d
    mov     ecx, dword [rsi + r11*4]
    movsxd  r11, ebp
    mov     dword [rdi + r11*4], ecx
    inc     ebp
    inc     r10d
    jmp     .pre
.pre_done:
    movsxd  r11, eax
    mov     ecx, dword [rsi + r11*4]
    movsxd  r11, ebp
    mov     dword [rdi + r11*4], ecx
    inc     ebp
    mov     r10d, r9d
.rest:
    cmp     r10d, r12d
    jge     .rest_done
    cmp     r10d, eax
    je      .rest_next
    movsxd  r11, r10d
    mov     ecx, dword [rsi + r11*4]
    movsxd  r11, ebp
    mov     dword [rdi + r11*4], ecx
    inc     ebp
.rest_next:
    inc     r10d
    jmp     .rest
.rest_done:
    jmp     .finish

.no_greater:
    ; 尾部全等于 v：最小元素也等于 v 则无解，否则最小元素移到末尾
    mov     ecx, dword [rsi]
    cmp     ecx, edx
    je      .impossible
    lea     rdi, [rel out]
    xor     ebp, ebp
    mov     r10d, 1
.shift:
    cmp     r10d, r12d
    jge     .shift_done
    movsxd  r11, r10d
    mov     ecx, dword [rsi + r11*4]
    movsxd  r11, ebp
    mov     dword [rdi + r11*4], ecx
    inc     ebp
    inc     r10d
    jmp     .shift
.shift_done:
    mov     ecx, dword [rsi]
    movsxd  r11, ebp
    mov     dword [rdi + r11*4], ecx
    inc     ebp
    jmp     .finish

.sorted_ok:
    lea     rdi, [rel out]
    xor     eax, eax
.copyout:
    cmp     eax, r12d
    jge     .copyout_done
    movsxd  r11, eax
    mov     ecx, dword [rsi + r11*4]
    mov     dword [rdi + r11*4], ecx
    inc     eax
    jmp     .copyout
.copyout_done:
    mov     dword [r14], r12d
    lea     rax, [rel out]
    jmp     .done

.finish:
    mov     dword [r14], ebp
    lea     rax, [rel out]
    jmp     .done

.impossible:
    mov     dword [r14], 0
    lea     rax, [rel out]

.done:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

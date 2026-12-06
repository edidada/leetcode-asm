; LeetCode 2171. Removing Minimum Number of Magic Beans
; long long minimumRemoval(int *beans, int beansSize)
; 排序后枚举最终保留的值 x = beans[i]。若保留 n - i 颗豆子，
; 剩余总和为 (n - i) * x，需要移除的豆子数为 total - (n - i) * x。
; 因此答案 = total - max((n - i) * beans[i])。

default rel

section .text

; 内部函数：原地堆排序
; rdi = 数组, esi = 长度
heap_sort:
    push    rbx
    push    r12
    sub     rsp, 8

    mov     r12d, esi               ; n
    mov     ebx, esi
    sar     ebx, 1
    dec     ebx                     ; 最后一个非叶节点

.build:
    test    ebx, ebx
    js      .heap_ready
    mov     r8d, ebx
    mov     r9d, r12d
    call    sift_down
    dec     ebx
    jmp     .build

.heap_ready:
    mov     ebx, r12d
    dec     ebx                     ; end
.extract:
    test    ebx, ebx
    jle     .done
    mov     eax, dword [rdi]
    mov     ecx, dword [rdi + rbx*4]
    mov     dword [rdi], ecx
    mov     dword [rdi + rbx*4], eax
    xor     r8d, r8d
    mov     r9d, ebx
    call    sift_down
    dec     ebx
    jmp     .extract
.done:
    add     rsp, 8
    pop     r12
    pop     rbx
    ret

; 内部函数：下滤
; rdi = 数组, r8d = 根下标, r9d = 堆大小
sift_down:
.loop:
    lea     eax, [r8*2 + 1]         ; left child
    cmp     eax, r9d
    jge     .done
    lea     edx, [rax + 1]          ; right child
    mov     r10d, eax
    cmp     edx, r9d
    jge     .have_child
    mov     r11d, dword [rdi + rdx*4]
    mov     ecx, dword [rdi + rax*4]
    cmp     r11d, ecx
    jle     .have_child
    mov     r10d, edx
.have_child:
    mov     ecx, dword [rdi + r8*4]
    mov     r11d, dword [rdi + r10*4]
    cmp     ecx, r11d
    jge     .done
    mov     dword [rdi + r8*4], r11d
    mov     dword [rdi + r10*4], ecx
    mov     r8d, r10d
    jmp     .loop
.done:
    ret

global minimumRemoval
minimumRemoval:
    push    rbx
    push    r12
    push    r13

    mov     r12, rdi                ; beans
    mov     r13d, esi               ; n

    xor     rbx, rbx                ; 总和
    xor     ecx, ecx
.sum:
    cmp     ecx, r13d
    jge     .sort
    mov     eax, dword [r12 + rcx*4]
    add     rbx, rax
    inc     ecx
    jmp     .sum

.sort:
    mov     rdi, r12
    mov     esi, r13d
    call    heap_sort

    xor     r8, r8                  ; 保留豆子的最大值
    xor     ecx, ecx
.scan:
    cmp     ecx, r13d
    jge     .answer
    mov     eax, dword [r12 + rcx*4]
    mov     rdx, r13
    sub     rdx, rcx
    imul    rdx, rax
    cmp     rdx, r8
    cmovg   r8, rdx
    inc     ecx
    jmp     .scan

.answer:
    mov     rax, rbx
    sub     rax, r8
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

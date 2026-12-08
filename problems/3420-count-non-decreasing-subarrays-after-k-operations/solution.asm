; LeetCode 3420. Count Non-Decreasing Subarrays After K Operations
; long long countNonDecreasingSubarrays(int *nums, int numsSize, int k)
; 从右往左固定窗口左端 l，用单调块（值从栈底到栈顶递增）维护窗口
; nums[l..r] 的“前缀最大值”分块结构：
;   - cost = Σ (块值 - nums[i])，即把窗口变成非降序所需的最少操作数；
;   - 加入 nums[l] 时，把队头（值 <= nums[l]）的块合并，并累加代价；
;   - 若 cost > k，从右端不断删除元素（该元素的代价增量正好是
;     最后一个块值 - nums[r]），块内计数减到 0 就弹出。
; 每个 l 的合法右端数量是 r - l + 1，累加到答案。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k

default rel

section .bss
align 4
nd_val:
    resd 100005
nd_cnt:
    resd 100005

section .text
global countNonDecreasingSubarrays
countNonDecreasingSubarrays:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 32
    mov     r12d, esi                   ; n
    mov     r13, rdi                    ; nums
    movsxd  r14, edx                    ; k
    lea     r15, [rel nd_val]
    xor     ecx, ecx
.clr:
    cmp     ecx, r12d
    jge     .clr_done
    mov     dword [r15 + rcx * 4], 0
    lea     r10, [rel nd_cnt]
    mov     dword [r10 + rcx * 4], 0
    inc     ecx
    jmp     .clr
.clr_done:
    mov     dword [rsp], r12d           ; head
    mov     dword [rsp + 4], r12d       ; tail
    mov     qword [rsp + 8], 0          ; cost
    mov     qword [rsp + 16], 0         ; ans
    lea     ebx, [r12 - 1]              ; l = n - 1
    lea     ebp, [r12 - 1]              ; r = n - 1
.loop:
    test    ebx, ebx
    js      .done
    mov     r8d, dword [r13 + rbx * 4]  ; x = nums[l]
    mov     r9d, 1                      ; 合并后的计数
.merge:
    mov     ecx, dword [rsp]            ; head
    mov     edx, dword [rsp + 4]        ; tail
    cmp     ecx, edx
    jge     .merge_done
    mov     r11d, dword [r15 + rcx * 4]
    cmp     r11d, r8d
    jg      .merge_done
    mov     eax, r8d
    sub     eax, r11d                   ; x - 块值
    lea     r10, [rel nd_cnt]
    mov     esi, dword [r10 + rcx * 4]  ; 块内元素个数
    movsxd  rax, eax
    movsxd  rsi, esi
    imul    rax, rsi
    add     qword [rsp + 8], rax        ; cost += (x - val) * cnt
    add     r9d, esi
    inc     dword [rsp]                 ; head++
    jmp     .merge
.merge_done:
    dec     dword [rsp]                 ; head--
    mov     ecx, dword [rsp]
    mov     dword [r15 + rcx * 4], r8d
    lea     r10, [rel nd_cnt]
    mov     dword [r10 + rcx * 4], r9d
.shrink:
    mov     rax, qword [rsp + 8]
    cmp     rax, r14
    jle     .shrunk
    mov     edx, dword [rsp + 4]
    dec     edx                         ; 最后一个块
    mov     esi, dword [r15 + rdx * 4]
    mov     eax, esi
    sub     eax, dword [r13 + rbp * 4]  ; 块值 - nums[r]
    movsxd  rax, eax
    sub     qword [rsp + 8], rax
    lea     r10, [rel nd_cnt]
    dec     dword [r10 + rdx * 4]
    jnz     .r_dec
    dec     dword [rsp + 4]             ; 块空，弹出
.r_dec:
    dec     ebp                         ; 丢掉最右端元素
    jmp     .shrink
.shrunk:
    mov     rax, rbp
    sub     rax, rbx
    inc     rax                         ; r - l + 1
    add     qword [rsp + 16], rax
    dec     ebx
    jmp     .loop
.done:
    mov     rax, qword [rsp + 16]
    add     rsp, 32
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

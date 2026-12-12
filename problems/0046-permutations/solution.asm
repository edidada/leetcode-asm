; LeetCode 46. Permutations
; int **permute(int *nums, int numsSize, int *returnSize, int **returnColumnSizes)
;
; 交换法回溯：把 nums 拷到 .bss 工作数组（不改调用方），permute(k) 里把
; work[k] 与 work[i] (i >= k) 依次交换、递归、再换回来；k == n 时
; malloc(n*4) 拷出一份结果。指针数组与列宽数组都在 .bss 静态区。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnColumnSizes,
;                    rcx = returnSize

default rel

extern malloc

section .bss
align 8
pm_n:       resd 1
pm_cnt:     resd 1
pm_work:    resd 64
pm_cols:    resd 1024
pm_out:     resq 1024

section .text

; ---------------------------------------------------------------------------
; pm_rec(edi = k)
; ---------------------------------------------------------------------------
pm_rec:
    push    rbx
    push    r12
    push    r13

    mov     r12d, edi               ; k
    mov     eax, [rel pm_n]
    cmp     r12d, eax
    jne     .recurse

    mov     edi, eax                ; malloc(n * 4)
    shl     edi, 2
    call    malloc wrt ..plt
    mov     rsi, rax
    lea     rbx, [rel pm_work]
    xor     ecx, ecx
.cp:
    cmp     ecx, r12d
    jge     .cp_done
    mov     edx, [rbx + rcx*4]
    mov     [rsi + rcx*4], edx
    inc     ecx
    jmp     .cp
.cp_done:
    lea     rdx, [rel pm_out]
    mov     ecx, [rel pm_cnt]
    mov     [rdx + rcx*8], rsi
    inc     ecx
    mov     [rel pm_cnt], ecx
    jmp     .done

.recurse:
    mov     r13d, r12d              ; i = k
.iloop:
    mov     eax, [rel pm_n]
    cmp     r13d, eax
    jge     .done
    lea     rbx, [rel pm_work]
    mov     eax, r12d
    mov     ecx, r13d
    mov     edx, [rbx + rax*4]
    mov     esi, [rbx + rcx*4]
    mov     [rbx + rax*4], esi
    mov     [rbx + rcx*4], edx

    mov     edi, r12d
    inc     edi
    call    pm_rec

    lea     rbx, [rel pm_work]
    mov     eax, r12d
    mov     ecx, r13d
    mov     edx, [rbx + rax*4]
    mov     esi, [rbx + rcx*4]
    mov     [rbx + rax*4], esi
    mov     [rbx + rcx*4], edx

    inc     r13d
    jmp     .iloop

.done:
    pop     r13
    pop     r12
    pop     rbx
    ret

; ---------------------------------------------------------------------------
; permute
; ---------------------------------------------------------------------------
global permute
permute:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    mov     r14, rdx                ; returnSize
    mov     r15, rcx                ; &returnColumnSizes

    mov     [rel pm_n], esi
    mov     dword [rel pm_cnt], 0

    lea     rbx, [rel pm_work]
    xor     ecx, ecx
.cp:
    cmp     ecx, r13d
    jge     .cp_done
    movsxd  rax, ecx
    mov     edx, [r12 + rax*4]
    mov     [rbx + rcx*4], edx
    inc     ecx
    jmp     .cp
.cp_done:
    lea     rax, [rel pm_cols]
    mov     [r15], rax

    xor     edi, edi
    call    pm_rec

    mov     eax, [rel pm_cnt]
    mov     [r14], eax

    lea     rdx, [rel pm_cols]
    xor     ecx, ecx
.fill:
    cmp     ecx, eax
    jge     .fill_done
    mov     [rdx + rcx*4], r13d
    inc     ecx
    jmp     .fill
.fill_done:
    lea     rax, [rel pm_out]

    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

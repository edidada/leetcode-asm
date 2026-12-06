; LeetCode 2191. Sort the Jumbled Numbers
; int *sortJumbled(int *mapping, int mappingSize, int *nums, int numsSize,
;                  int *returnSize)
; 先把每个数字按 mapping 转换成映射值，再对下标做稳定排序，
; 最后按排序后的下标输出原数组。
;
; 映射值可能超过 32 位，因此用 64 位保存。

default rel

%define MAX_N 30001

section .bss
align 8
jumble_mapped:
    resq MAX_N
jumble_index:
    resd MAX_N
jumble_tmp:
    resd MAX_N
jumble_result:
    resd MAX_N

section .text

; 内部函数：按 jumble_mapped 对 jumble_index 做稳定归并排序
; ecx = n
merge_sort_idx:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r15d, ecx               ; n
    lea     rbp, [rel jumble_mapped]
    lea     r12, [rel jumble_index]
    lea     r13, [rel jumble_tmp]
    mov     r14d, 1                 ; width

.width_loop:
    cmp     r14d, r15d
    jge     .done
    xor     ebx, ebx                ; left

.block_loop:
    cmp     ebx, r15d
    jge     .next_width

    lea     r8d, [rbx + r14]
    cmp     r8d, r15d
    cmovg   r8d, r15d               ; mid = min(left + width, n)
    mov     r9d, r8d

    lea     r10d, [rbx + r14*2]
    cmp     r10d, r15d
    cmovg   r10d, r15d              ; right = min(left + 2*width, n)
    mov     r11d, r10d

    mov     edx, ebx                ; k
    mov     eax, ebx                ; i
    mov     ecx, r9d                ; j

.merge_loop:
    cmp     eax, r9d
    jge     .copy_right
    cmp     ecx, r11d
    jge     .copy_left

    mov     esi, dword [r12 + rax*4]
    mov     edi, dword [r12 + rcx*4]
    mov     rsi, qword [rbp + rsi*8]
    mov     rdi, qword [rbp + rdi*8]
    cmp     rsi, rdi
    jg      .take_right

    ; 相等时取左边的元素，保证稳定
    mov     esi, dword [r12 + rax*4]
    mov     dword [r13 + rdx*4], esi
    inc     eax
    inc     edx
    jmp     .merge_loop

.take_right:
    mov     esi, dword [r12 + rcx*4]
    mov     dword [r13 + rdx*4], esi
    inc     ecx
    inc     edx
    jmp     .merge_loop

.copy_left:
    cmp     eax, r9d
    jge     .block_done
    mov     esi, dword [r12 + rax*4]
    mov     dword [r13 + rdx*4], esi
    inc     eax
    inc     edx
    jmp     .copy_left

.copy_right:
    cmp     ecx, r11d
    jge     .block_done
    mov     esi, dword [r12 + rcx*4]
    mov     dword [r13 + rdx*4], esi
    inc     ecx
    inc     edx
    jmp     .copy_right

.block_done:
    lea     ebx, [rbx + r14*2]
    jmp     .block_loop

.next_width:
    xor     eax, eax
.copy_back:
    cmp     eax, r15d
    jge     .copied_back
    mov     esi, dword [r13 + rax*4]
    mov     dword [r12 + rax*4], esi
    inc     eax
    jmp     .copy_back
.copied_back:
    add     r14d, r14d
    jmp     .width_loop

.done:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

global sortJumbled
sortJumbled:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; mapping
    mov     r13, rdx                ; nums
    mov     r14d, ecx               ; n
    mov     r15, r8                 ; returnSize

    lea     r11, [rel jumble_mapped]
    xor     ebx, ebx
.map_loop:
    cmp     ebx, r14d
    jge     .map_done
    mov     eax, dword [r13 + rbx*4]
    test    eax, eax
    jnz     .map_nonzero

    mov     eax, dword [r12]        ; 数字 0 映射为 mapping[0]
    mov     qword [r11 + rbx*8], rax
    jmp     .map_next

.map_nonzero:
    mov     r8d, eax                ; 当前数字
    xor     r9d, r9d                ; 映射值
    mov     r10, 1                  ; 位权
.map_digit:
    test    r8d, r8d
    jz      .map_store
    mov     eax, r8d
    xor     edx, edx
    mov     ecx, 10
    div     ecx                     ; eax = 商, edx = 最低位
    mov     r8d, eax
    mov     eax, dword [r12 + rdx*4]
    imul    rax, r10
    add     r9, rax
    imul    r10, r10, 10
    jmp     .map_digit
.map_store:
    mov     qword [r11 + rbx*8], r9

.map_next:
    inc     ebx
    jmp     .map_loop

.map_done:
    lea     r11, [rel jumble_index]
    xor     ebx, ebx
.init_index:
    cmp     ebx, r14d
    jge     .sort
    mov     dword [r11 + rbx*4], ebx
    inc     ebx
    jmp     .init_index

.sort:
    mov     ecx, r14d
    call    merge_sort_idx

    lea     r11, [rel jumble_index]
    lea     r10, [rel jumble_result]
    xor     ebx, ebx
.build:
    cmp     ebx, r14d
    jge     .finish
    mov     eax, dword [r11 + rbx*4]
    mov     eax, dword [r13 + rax*4]
    mov     dword [r10 + rbx*4], eax
    inc     ebx
    jmp     .build

.finish:
    mov     dword [r15], r14d
    mov     rax, r10
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

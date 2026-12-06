; LeetCode 2295. Replace Elements in an Array
; int *arrayChange(int *nums, int numsSize, int **operations,
;                  int operationsSize, int *operationsColSize, int *returnSize)
; 每次操作把值 operations[i][0] 替换成 operations[i][1]。
; 用开放寻址哈希表维护「值 -> 当前下标」，这样 O(1) 就能找到旧值的位置。
; 新值插入时覆盖旧槽位；被替换掉的旧值即使留下过期记录也不影响查询。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = operations,
;                     ecx = operationsSize, r8 = operationsColSize,
;                     r9 = returnSize, 返回值 rax

default rel

section .bss
align 4
change_keys:
    resd 262144
align 4
change_vals:
    resd 262144

section .text
global arrayChange
arrayChange:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi                    ; nums
    mov     r12, rdx                    ; operations
    mov     r13d, ecx                   ; operationsSize
    mov     r14, r9                    ; returnSize
    mov     dword [r14], esi

    ; 清空哈希表的 key（value 均 >= 1，0 表示空槽）
    lea     r8, [rel change_keys]
    xor     ecx, ecx
.clear:
    cmp     ecx, 262144
    jge     .build
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    jmp     .clear

    ; 初始 nums 中每个值 -> 下标
.build:
    xor     ecx, ecx
.build_loop:
    cmp     ecx, esi
    jge     .ops_init
    mov     edi, dword [rbx + rcx*4]
    mov     edx, ecx
    call    change_insert
    inc     ecx
    jmp     .build_loop

.ops_init:
    xor     ecx, ecx
.ops_loop:
    cmp     ecx, r13d
    jge     .done
    mov     rax, qword [r12 + rcx*8]
    mov     edi, dword [rax]            ; 旧值
    mov     r10d, dword [rax + 4]       ; 新值

    call    change_lookup               ; eax = 旧值下标
    mov     edx, eax
    mov     dword [rbx + rdx*4], r10d   ; nums[index] = 新值

    mov     edi, r10d
    call    change_insert               ; 新值 -> index
    inc     ecx
    jmp     .ops_loop

.done:
    mov     rax, rbx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; change_lookup: edi = value, 返回 eax = index
; 只破坏 eax, r9, r11
change_lookup:
    lea     r9, [rel change_keys]
    mov     eax, edi
    mov     r11d, 0x9e3779b1
    imul    eax, r11d
    and     eax, 262143
.loop:
    mov     r11d, dword [r9 + rax*4]
    test    r11d, r11d
    jz      .miss
    cmp     r11d, edi
    je      .found
    inc     eax
    and     eax, 262143
    jmp     .loop
.found:
    lea     r9, [rel change_vals]
    mov     eax, dword [r9 + rax*4]
    ret
.miss:
    xor     eax, eax
    ret

; change_insert: edi = value, edx = index
; 只破坏 eax, r9, r11；保留 edx, ecx, r10
change_insert:
    lea     r9, [rel change_keys]
    mov     eax, edi
    mov     r11d, 0x9e3779b1
    imul    eax, r11d
    and     eax, 262143
.loop:
    mov     r11d, dword [r9 + rax*4]
    test    r11d, r11d
    jz      .empty
    cmp     r11d, edi
    je      .store
    inc     eax
    and     eax, 262143
    jmp     .loop
.empty:
    mov     dword [r9 + rax*4], edi
.store:
    lea     r9, [rel change_vals]
    mov     dword [r9 + rax*4], edx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

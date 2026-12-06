; LeetCode 1609. Even Odd Tree
; bool isEvenOddTree(struct TreeNode *root)
; 按层 BFS：偶数层要求奇数且严格递增，奇数层要求偶数且严格递减。
;
; TreeNode: val 在偏移 0，left 在偏移 8，right 在偏移 16
; System V AMD64 ABI: rdi = root, 返回值 eax

default rel

section .bss
align 8
eot_queue:
    resq 200000

section .text
global isEvenOddTree
isEvenOddTree:
    test    rdi, rdi
    jz      .true

    lea     r11, [rel eot_queue]
    mov     [r11], rdi              ; 根节点入队
    xor     r8d, r8d                ; head = 0
    mov     r9d, 1                  ; tail = 1
    xor     r10d, r10d              ; level = 0

.level:
    cmp     r8d, r9d
    jge     .true
    mov     ecx, r9d                ; 本层结束位置
    xor     esi, esi                ; prev
    xor     edi, edi                ; have_prev

.node:
    cmp     r8d, ecx
    jge     .next_level
    mov     rax, [r11 + r8*8]
    inc     r8d
    mov     edx, [rax]              ; val

    test    r10d, 1
    jnz     .odd_level

    ; 偶数层：val 必须为奇数，且严格递增
    test    edx, 1
    jz      .false
    test    edi, edi
    jz      .even_set
    cmp     edx, esi
    jle     .false
.even_set:
    mov     esi, edx
    mov     edi, 1
    jmp     .enqueue

.odd_level:
    ; 奇数层：val 必须为偶数，且严格递减
    test    edx, 1
    jnz     .false
    test    edi, edi
    jz      .odd_set
    cmp     edx, esi
    jge     .false
.odd_set:
    mov     esi, edx
    mov     edi, 1

.enqueue:
    mov     rdx, [rax + 8]          ; left
    test    rdx, rdx
    jz      .enqueue_right
    mov     [r11 + r9*8], rdx
    inc     r9d
.enqueue_right:
    mov     rdx, [rax + 16]         ; right
    test    rdx, rdx
    jz      .node
    mov     [r11 + r9*8], rdx
    inc     r9d
    jmp     .node

.next_level:
    inc     r10d
    jmp     .level

.true:
    mov     eax, 1
    ret

.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

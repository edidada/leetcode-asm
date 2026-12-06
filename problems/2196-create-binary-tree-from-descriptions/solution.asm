; LeetCode 2196. Create Binary Tree From Descriptions
; struct TreeNode *createBinaryTree(int **descriptions, int descriptionsSize,
;                                   int *descriptionsColSize)
; 因为节点值不超过 100000，用静态数组当节点池：直接按下标建立父子指针，
; 同时记录哪些值出现过、哪些值当过孩子，最后没当过孩子的就是根。
;
; TreeNode: val 偏移 0，left 偏移 8，right 偏移 16
; descriptions[i] = [parent, child, isLeft]

default rel

%define MAXV 100001

section .bss
align 8
bt_nodes:   resq MAXV * 3
bt_seen:    resb MAXV
bt_haspar:  resb MAXV

section .text
global createBinaryTree
createBinaryTree:
    push    rbx
    push    r12
    push    r13
    push    r14

    mov     r12, rdi                ; descriptions
    mov     r13d, esi               ; descriptionsSize

    ; 清空节点池与标记数组
    lea     rdi, [rel bt_nodes]
    mov     ecx, MAXV * 3
    xor     eax, eax
    rep stosq

    lea     rdi, [rel bt_seen]
    mov     ecx, MAXV
    xor     eax, eax
    rep stosb

    lea     rdi, [rel bt_haspar]
    mov     ecx, MAXV
    xor     eax, eax
    rep stosb

    lea     rbx, [rel bt_nodes]
    xor     r14d, r14d              ; i = 0

.loop:
    cmp     r14d, r13d
    jge     .find_root

    mov     rax, qword [r12 + r14*8]    ; 当前三元组
    mov     ecx, dword [rax]            ; parent
    mov     edx, dword [rax + 4]        ; child
    mov     r8d, dword [rax + 8]        ; isLeft

    lea     r9, [rel bt_seen]
    mov     byte [r9 + rcx], 1
    mov     byte [r9 + rdx], 1
    lea     r10, [rel bt_haspar]
    mov     byte [r10 + rdx], 1

    ; 孩子节点
    imul    r11, rdx, 24
    add     r11, rbx
    mov     dword [r11], edx

    ; 父亲节点
    imul    rax, rcx, 24
    add     rax, rbx
    mov     dword [rax], ecx
    test    r8d, r8d
    jz      .set_right
    mov     qword [rax + 8], r11
    jmp     .next
.set_right:
    mov     qword [rax + 16], r11
.next:
    inc     r14d
    jmp     .loop

.find_root:
    mov     ecx, 1
.fr:
    cmp     ecx, MAXV
    jge     .none
    lea     r9, [rel bt_seen]
    cmp     byte [r9 + rcx], 0
    je      .next_v
    lea     r10, [rel bt_haspar]
    cmp     byte [r10 + rcx], 0
    jne     .next_v
    imul    rax, rcx, 24
    add     rax, rbx
    jmp     .out
.next_v:
    inc     ecx
    jmp     .fr
.none:
    xor     eax, eax
.out:
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

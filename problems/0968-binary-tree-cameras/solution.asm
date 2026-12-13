; LeetCode 968. Binary Tree Cameras
default rel
section .bss
cam968:  resd 1
section .text
global minCameraCover

; int minCameraCover(struct TreeNode *root)
; dfs 返回：0 = 未被覆盖，1 = 放置了摄像头，2 = 已被覆盖
minCameraCover:
    push rbx
    mov dword [rel cam968], 0
    call dfs968
    test eax, eax
    jnz .done
    inc dword [rel cam968]
.done:
    mov eax, [rel cam968]
    pop rbx
    ret

dfs968:
    push rbx
    push r12
    sub rsp, 8
    test rdi, rdi
    jz .covered               ; 空结点视为已覆盖
    mov r12, rdi
    mov rdi, [r12+8]
    call dfs968
    mov ebx, eax              ; 左
    mov rdi, [r12+16]
    call dfs968
    ; 右在 eax
    test ebx, ebx
    jz .need                  ; 左未覆盖
    test eax, eax
    jz .need
    ; 有孩子在放摄像头 -> 本结点被覆盖
    cmp ebx, 1
    je .has
    cmp eax, 1
    je .has
    xor eax, eax              ; 本结点未被覆盖
    jmp .out
.need:
    inc dword [rel cam968]
    mov eax, 1
    jmp .out
.has:
    mov eax, 2
    jmp .out
.covered:
    mov eax, 2
.out:
    add rsp, 8
    pop r12
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
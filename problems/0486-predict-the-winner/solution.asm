; LeetCode 486. Predict the Winner
; bool predictTheWinner(int *nums, int numsSize)
;
; dp[i][j] = 当前玩家在区间 [i,j] 上相对对手能取得的最大净胜分。
; dp[i][j] = max(nums[i] - dp[i+1][j], nums[j] - dp[i][j-1])

default rel

section .bss
align 4
dp486: resd 441

section .text

global predictTheWinner
predictTheWinner:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    mov     r13d, esi
    lea     r14, [rel dp486]

    xor     ecx, ecx
.diag:
    cmp     ecx, r13d
    jge     .diagd
    movsxd  rax, ecx
    mov     edx, [r12 + rax*4]
    imul    eax, ecx, 21
    add     eax, ecx
    movsxd  rax, eax
    mov     [r14 + rax*4], edx
    inc     ecx
    jmp     .diag
.diagd:
    mov     r15d, 2
.len:
    cmp     r15d, r13d
    jg      .ret
    xor     ebx, ebx
.i:
    mov     eax, ebx
    add     eax, r15d
    dec     eax                  ; j
    cmp     eax, r13d
    jge     .lenext
    ; edx = nums[i] - dp[i+1][j]
    movsxd  rcx, ebx
    mov     edx, [r12 + rcx*4]
    mov     ecx, ebx
    inc     ecx
    imul    ecx, ecx, 21
    add     ecx, eax
    movsxd  rcx, ecx
    sub     edx, [r14 + rcx*4]
    ; ebx? = nums[j] - dp[i][j-1]
    mov     ecx, eax
    movsxd  rcx, ecx
    mov     r8d, [r12 + rcx*4]
    mov     ecx, ebx
    imul    ecx, ecx, 21
    add     ecx, eax
    dec     ecx
    movsxd  rcx, ecx
    sub     r8d, [r14 + rcx*4]
    cmp     r8d, edx
    jle     .keep
    mov     edx, r8d
.keep:
    mov     ecx, ebx
    imul    ecx, ecx, 21
    add     ecx, eax
    movsxd  rcx, ecx
    mov     [r14 + rcx*4], edx
    inc     ebx
    jmp     .i
.lenext:
    inc     r15d
    jmp     .len
.ret:
    mov     eax, r13d
    dec     eax
    movsxd  rax, eax
    mov     eax, [r14 + rax*4]
    test    eax, eax
    setns   al
    movzx   eax, al
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret
.intel_syntax noprefix
# LeetCode 959. Regions Cut By Slashes
# 2n x 2n 像素网格 + 4 邻域 BFS 统计连通块

.bss
.balign 8
blk959: .zero 3700
.balign 8
seen959: .zero 3700
.balign 8
stk959: .zero 60000
.text
.globl regionsBySlashes

# int regionsBySlashes(char **grid, int gridSize)
regionsBySlashes:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 8
mov r12, rdi
mov r13d, esi  # n
lea eax, [r13 + r13]  # W = 2n
mov r14d, eax
imul eax, eax  # W*W
mov r15d, eax  # 像素总数
# 清零 blk/seen
lea rdi, [rip+blk959]
xor eax, eax
mov ecx, 3700
rep stosb
lea rdi, [rip+seen959]
mov ecx, 3700
rep stosb
# 标记阻挡
xor ebx, ebx  # r
L_regionsBySlashes__row:
cmp ebx, r13d
jge L_regionsBySlashes__bfs
xor ebp, ebp  # c
L_regionsBySlashes__col:
cmp ebp, r13d
jge L_regionsBySlashes__rownext
mov rdi, [r12 + rbx*8]
movzx eax, byte ptr [rdi + rbp]
cmp al, '/'
je L_regionsBySlashes__slash
cmp al, 92  # '\\'
je L_regionsBySlashes__bslash
jmp L_regionsBySlashes__cnext
L_regionsBySlashes__slash:
# '/' 阻挡 右上(2r,2c+1) 与 左下(2r+1,2c)
lea ecx, [rbx + rbx]
imul ecx, r14d
lea edx, [rbp + rbp]
add ecx, edx  # 2r*W+2c
lea r8, [rip+blk959]
inc ecx
mov byte ptr [r8 + rcx], 1
add ecx, r14d
dec ecx
mov byte ptr [r8 + rcx], 1
jmp L_regionsBySlashes__cnext
L_regionsBySlashes__bslash:
lea ecx, [rbx + rbx]
imul ecx, r14d
lea edx, [rbp + rbp]
add ecx, edx
lea r8, [rip+blk959]
mov byte ptr [r8 + rcx], 1
add ecx, r14d
inc ecx
mov byte ptr [r8 + rcx], 1
L_regionsBySlashes__cnext:
inc ebp
jmp L_regionsBySlashes__col
L_regionsBySlashes__rownext:
inc ebx
jmp L_regionsBySlashes__row
L_regionsBySlashes__bfs:
xor r9d, r9d  # 连通块数
xor ebx, ebx  # 起点扫描
L_regionsBySlashes__scan:
cmp ebx, r15d
jge L_regionsBySlashes__done
lea r8, [rip+seen959]
cmp byte ptr [r8 + rbx], 0
jne L_regionsBySlashes__snext
lea r8, [rip+blk959]
cmp byte ptr [r8 + rbx], 0
jne L_regionsBySlashes__snext
inc r9d
# 入栈
lea r8, [rip+stk959]
mov [r8], ebx
mov ecx, 1  # top
L_regionsBySlashes__pop:
test ecx, ecx
jz L_regionsBySlashes__snext
dec ecx
lea r8, [rip+stk959]
mov ebp, [r8 + rcx*4]  # 当前像素
lea r10, [rip+seen959]
cmp byte ptr [r10 + rbp], 0
jne L_regionsBySlashes__pop
mov byte ptr [r10 + rbp], 1
# 四邻居：上 -W、下 +W、左 -1、右 +1（需同列/行边界）
# 左
mov eax, ebp
mov edi, eax
xor edx, edx
div r14d  # eax=行, edx=列
mov r11d, eax  # 行
# 上
test r11d, r11d
jz L_regionsBySlashes__no_up
mov eax, ebp
sub eax, r14d
call push959
L_regionsBySlashes__no_up:
# 下
lea eax, [r11 + 1]
cmp eax, r14d
jge L_regionsBySlashes__no_dn
mov eax, ebp
add eax, r14d
call push959
L_regionsBySlashes__no_dn:
# 左
test edx, edx
jz L_regionsBySlashes__no_lf
mov eax, ebp
dec eax
call push959
L_regionsBySlashes__no_lf:
# 右
lea eax, [rdx + 1]
cmp eax, r14d
jge L_regionsBySlashes__no_rt
mov eax, ebp
inc eax
call push959
L_regionsBySlashes__no_rt:
jmp L_regionsBySlashes__pop
L_regionsBySlashes__snext:
inc ebx
jmp L_regionsBySlashes__scan
L_regionsBySlashes__done:
mov eax, r9d
add rsp, 8
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

# 把 eax 像素入栈（若未访问且未阻挡），ecx 为栈顶计数
push959:
lea r8, [rip+seen959]
cmp byte ptr [r8 + rax], 0
jne L_push959__ret
lea r8, [rip+blk959]
cmp byte ptr [r8 + rax], 0
jne L_push959__ret
lea r8, [rip+stk959]
mov [r8 + rcx*4], eax
inc ecx
L_push959__ret:
ret

.section .note.GNU-stack,"",@progbits


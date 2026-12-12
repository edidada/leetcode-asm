# 3331. Find Subtree Sizes After Changes（GAS 版）

[LeetCode](https://leetcode.com/problems/find-subtree-sizes-after-changes/)

## 思路

第一步：在原树上做 DFS 先序遍历。维护当前路径上每种字符最近出现的结点，
对每个结点 `v`，若路径上存在与 `s[v]` 相同的祖先，就把它的父亲改成最近的那个；
否则保持原父亲。

第二步：先序序列保证父亲一定在儿子前面，因此按先序逆序累加：
`size[parent[v]] += size[v]`，即可得到每个结点最终的子树大小。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。

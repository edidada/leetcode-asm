# 1377. Frog Position After T Seconds（GAS 版）

[LeetCode](https://leetcode.com/problems/frog-position-after-t-seconds/)

## 思路

树上的概率传播：除了父节点以外，`u` 的每个子节点被选中的概率都是 `p / children(u)`。

DFS 时带上 `(节点, 父节点, 深度, 当前概率)`：

- 若当前节点就是 `target`：深度恰好为 `t`（青蛙最后停在这一跳）或者它是叶子（无处可跳，会停在原地）时返回当前概率，否则返回 0。
- 其它情况：深度已经到 `t` 就返回 0；否则把概率均分给子节点递归累加。

注意 1 号点的父节点用 0 表示（节点编号从 1 开始），子节点个数等于度数减去是否有父节点。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。

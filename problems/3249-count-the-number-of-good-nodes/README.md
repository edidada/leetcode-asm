# 3249. Count the Number of Good Nodes

[LeetCode](https://leetcode.com/problems/count-the-number-of-good-nodes/)

## 思路

树有 `n = edgesSize + 1` 个节点。先建邻接表，用显式栈做一次迭代 DFS
得到先序序列，这样父节点一定排在子节点之前。

然后逆序遍历先序序列：

- 用 `size[u] = 1 + sum(size[child])` 计算子树大小；
- 同时检查所有孩子的 `size` 是否相同；
- 若相同（叶子视为 vacuously true），则 `u` 是好节点。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。

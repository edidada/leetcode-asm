# 2265. Count Nodes Equal to Average of Subtree

[LeetCode](https://leetcode.com/problems/count-nodes-equal-to-average-of-subtree/)

## 思路

对树做后序遍历。递归函数同时返回两个值：子树所有节点值之和、子树节点个数。回到当前节点后，判断

```text
floor(sum / count) == node->val
```

是否成立。为了避免整数除法，用等价的乘法判断：

```text
val * count <= sum && sum - val * count < count
```

满足条件就把答案加一。

## 复杂度

- 时间：O(n)
- 空间：O(h)，h 为树高（递归栈）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。

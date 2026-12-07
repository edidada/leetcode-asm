# 2593. Find Score of an Array After Marking All Elements

[LeetCode](https://leetcode.com/problems/find-score-of-an-array-after-marking-all-elements/)

## 思路

把每个元素的值和下标打包成一个 64 位键 `(value << 17) | index`，按键升序排序。

然后按顺序扫描：若当前下标未被标记，就把它的值加入得分，并标记它自己以及左右相邻的下标。

值较小时键也较小，因此排序后天然按“值优先，下标其次”的顺序处理，符合题意。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)（键数组与标记数组）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。

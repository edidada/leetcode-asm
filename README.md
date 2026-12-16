# leetcode-asm

[![CI](https://github.com/edidada/leetcode-asm/actions/workflows/ci.yml/badge.svg)](https://github.com/edidada/leetcode-asm/actions/workflows/ci.yml)

用 **纯 NASM 汇编（x86-64, System V ABI）** 实现 LeetCode 算法题，并用 C 测试程序验证正确性。每次 push 都由 GitHub Actions 在 Linux x86-64 上编译并运行全部测试。

> LeetCode 在线判题不直接接受汇编语言。本仓库采用「纯 ASM 实现 + C 测试驱动」的方式刷题，既保留汇编实现，也能在本地和 CI 中自动验证。

## 当前进度

截至 **2026-12-16**，已完成 **2369 道**题，全部通过 GitHub Actions 中的 CI 测试；状态见上方徽章。

> 题目数量较多，完整列表见 `problems/` 目录；CMake 会自动发现每个包含 `solution.asm` 和 `test.c` 的子目录。下表列出部分入门题与最近补齐的早期遗留题的实现要点，其余 2019 道均有独立 `README.md`。分批进度与最近新增题目清单见 [docs/PROGRESS.md](docs/PROGRESS.md)。

### GAS（AT&T 语法）分支进度

`linux_gas` 分支额外维护 `gas/` 目录，用 GNU `as` 的 **AT&T 语法**实现同一批题目，由 `.github/workflows/gas-ci.yml` 在 Linux x86-64 上逐题汇编、链接并运行测试。

截至 **2026-12-16**，`gas/` 已完成 **2369 道**题，与主线 NASM 题号/目录数完全对齐，全部通过 GitHub Actions 全量验证；每题目录含 `solution.s`、`test.c`、`README.md`，详细清单与实现要点见 [gas/README.md](gas/README.md)。

| 批次 | 题号范围 | 题数 | CI |
|------|----------|------|----|
| 初始 | 1、136、268、704 | 4 | 通过 |
| 第一批 | 0002–0101 | 50 | 通过 |
| 第二批 | 0104–0236 | 50 | 通过 |
| 第三批 | 0237–0415 | 50 | 通过 |
| 第四批 | 0434–0728 | 50 | 通过 |
| 第五批 | 0744–1207 | 50 | 通过 |
| 第六批 | 1213–1431 | 50 | 通过 |
| 第七批 | 1437–1592 | 50 | 通过 |
| 第八批 | 1598–1732 | 50 | 通过 |
| 第九批 | 1733–1817 | 50 | 通过 |
| 第十批 | 1818–1904 | 50 | 通过 |
| 第十一批 | 1905–2011 | 50 | 通过 |
| 第十二批 | 2012–2122 | 50 | 通过 |
| 第十三批 | 2124–2224 | 50 | 通过 |
| 第十四批 | 2226–2306 | 50 | 通过 |
| 第十五批 | 2309–2413 | 50 | 通过 |
| 第十六批 | 2414–2516 | 50 | 通过 |
| 第十七批 | 2517–2611 | 50 | 通过 |
| 第十八批 | 2614–2784 | 50 | 通过 |
| 第十九批 | 2798–3025 | 50 | 通过 |
| 第二十批 | 3028–3144 | 50 | 通过 |
| 第二十一批 | 3146–3224 | 50 | 通过 |
| 第二十二批 | 0748–0846 | 50 | 通过 |
| 全量补齐 | 0001–4014 | 1948 | 通过 |
| 新题批（NASM + GAS 同步） | 4126–4136 | 8 | 通过 |
| 新题批（NASM + GAS 同步） | 4132–4137 | 3 | 通过 |
| 早期遗留补齐（NASM + GAS 同步） | 0003–0045 | 10 | 通过 |
| 早期遗留补齐（NASM + GAS 同步·续） | 0004–0048 | 7 | 通过 |
| 早期遗留补齐（NASM + GAS 同步·六） | 0040/0043/0044/0065/0087 | 5 | 通过 |
| 早期遗留补齐（NASM + GAS 同步·七） | 0049/0051/0068/0076/0085 | 5 | 通过 |
| 早期遗留补齐（NASM + GAS 同步·八） | 0090/0093/0099/0102/0103/0107/0113/0118 | 8 | 通过 |
| 早期遗留补齐（NASM + GAS 同步·九） | 0105/0106/0109/0114/0115 | 5 | 通过 |
| 早期遗留补齐（NASM + GAS 同步·十） | 0116/0117 | 2 | 通过 |
| 早期遗留补齐（NASM + GAS 同步·十一） | 0095 | 1 | 通过 |
| 早期遗留补齐（NASM + GAS 同步·十二） | 0124–0154 | 14 | 通过 |
| 早期遗留补齐（NASM + GAS 同步·十三） | 0149–0227 | 9 | 通过 |
| 早期遗留补齐（NASM + GAS 同步·十四） | 0224–0700 缺口 | 8 | 通过 |
| 早期遗留补齐（NASM + GAS 同步·十五） | 0701–0998 缺口 | 27 | 通过 |
| 早期遗留补齐（NASM + GAS 同步·十六） | 0127–0461 缺口 | 27 | 通过 |
| 早期遗留补齐（NASM + GAS 同步·十七） | 0462–0563 区间 | 15 | 通过 |
| 早期遗留补齐（NASM + GAS 同步·十八） | 0487–0566 缺口 | 14 | 通过 |
| 早期遗留补齐（NASM + GAS 同步·十九） | 0278–0611 缺口 | 18 | 通过 |
| 早期遗留补齐（NASM + GAS 同步·二十） | 0148–0700 区间 | 29 | 通过 |
| 早期遗留补齐（NASM + GAS 同步·二十一） | 0720–0947 缺口 | 29 | 通过 |
| 第二十三批 | 0433–0464 | 6 | 通过 |
| 第二十四批 | 0131–0637 | 11 | 通过 |
| 第二十五批 | 0236–0440 | 6 | 通过 |
| 第二十六批 | 0589–3033 | 8 | 通过 |
| 第二十七批 | 0592–0654 | 5 | 通过 |
| 第二十八批 | 0609–0972 | 29 | 通过 |
| 第二十九批 | 0273–0698 | 29 | 通过 |
| 批 31（续） | 0173–0901 | 17 | 通过 |
| 批 31（续二） | 0146–1286 | 6 | 通过 |
| **合计** |  | **2369** |  |

### 第十一批（0701–0998，共 27 题，NASM 与 GAS 同批同步）

新增题号与核心思路：

0701 BST 插入（静态节点池递归）、0712 两串最小 ASCII 删除和（二维 DP）、0713 乘积小于 K 的子数组（滑动窗口）、0714 含手续费的股票（双状态 DP）、0718 最长重复子数组（滚动 DP）、0725 分隔链表（长度拆分）、0733 图像渲染（4 邻域 BFS）、0735 行星碰撞（栈）、0738 单调递增数字（数位扫描回填 9）、0740 删除并获得点数（计数 + 打家劫舍）、0783 BST 最小差值（中序相邻比较）、0785 二分图判定（BFS 二染色）、0793 阶乘末尾零的原像个数（二分 + 64 位除法）、0800 相似 RGB（每字节按 17 取整）、0801 使序列递增的最小交换（双状态 DP）、0802 找到最终的安全状态（三色 DFS）、0814 二叉树剪枝（后序剪零）、0817 链表组件（值域标记 + 段计数）、0826 安排工作以获最大利润（难度桶 + 前缀最大）、0828 统计唯一字符子串（左右最近同字符）、0872 叶子相似的树（叶子序列比较）、0897 递增顺序搜索树（中序重建右链）、0951 翻转等价二叉树（递归双分支）、0958 完全二叉树判定（含空指针层序）、0979 在二叉树中分配硬币（后序盈余绝对值累加）、0993 二叉树的堂兄弟节点（带父指针逐层 BFS）、0998 最大二叉树 II（沿右子树插入）。

另将已有目录 0764（最大加号标志）、0765（情侣牵手）改写为两侧同实现，可与本批一起复核。

| # | 题目 | 汇编实现要点 | 时间 | 空间 |
|---|------|--------------|------|------|
| 1 | [Two Sum](https://leetcode.com/problems/two-sum/) | 双重循环枚举下标 | O(n²) | O(1) |
| 7 | [Reverse Integer](https://leetcode.com/problems/reverse-integer/) | 64 位累加 + 溢出检查 | O(log n) | O(1) |
| 9 | [Palindrome Number](https://leetcode.com/problems/palindrome-number/) | 反转数字后比较 | O(log n) | O(1) |
| 11 | [Container With Most Water](https://leetcode.com/problems/container-with-most-water/) | 双指针收缩较短一侧 | O(n) | O(1) |
| 13 | [Roman to Integer](https://leetcode.com/problems/roman-to-integer/) | 当前值小于后继值则减 | O(n) | O(1) |
| 14 | [Longest Common Prefix](https://leetcode.com/problems/longest-common-prefix/) | 候选前缀逐字符缩小 | O(S) | O(1) |
| 20 | [Valid Parentheses](https://leetcode.com/problems/valid-parentheses/) | 静态数组模拟栈 | O(n) | O(n) |
| 21 | [Merge Two Sorted Lists](https://leetcode.com/problems/merge-two-sorted-lists/) | 哑结点 + 尾指针 | O(m+n) | O(1) |
| 26 | [Remove Duplicates from Sorted Array](https://leetcode.com/problems/remove-duplicates-from-sorted-array/) | 快慢指针 | O(n) | O(1) |
| 27 | [Remove Element](https://leetcode.com/problems/remove-element/) | 快慢指针保留非目标元素 | O(n) | O(1) |
| 35 | [Search Insert Position](https://leetcode.com/problems/search-insert-position/) | 二分查找返回插入点 | O(log n) | O(1) |
| 53 | [Maximum Subarray](https://leetcode.com/problems/maximum-subarray/) | Kadane + `cmov` | O(n) | O(1) |
| 58 | [Length of Last Word](https://leetcode.com/problems/length-of-last-word/) | 从末尾跳过空格并计数 | O(n) | O(1) |
| 66 | [Plus One](https://leetcode.com/problems/plus-one/) | 末位进位处理 | O(n) | O(n) |
| 69 | [Sqrt(x)](https://leetcode.com/problems/sqrtx/) | 64 位二分查找 | O(log x) | O(1) |
| 70 | [Climbing Stairs](https://leetcode.com/problems/climbing-stairs/) | 斐波那契迭代 | O(n) | O(1) |
| 88 | [Merge Sorted Array](https://leetcode.com/problems/merge-sorted-array/) | 从后向前归并 | O(m+n) | O(1) |
| 104 | [Maximum Depth of Binary Tree](https://leetcode.com/problems/maximum-depth-of-binary-tree/) | 递归求左右子树深度 | O(n) | O(h) |
| 121 | [Best Time to Buy and Sell Stock](https://leetcode.com/problems/best-time-to-buy-and-sell-stock/) | 最低价 + 最大利润 | O(n) | O(1) |
| 125 | [Valid Palindrome](https://leetcode.com/problems/valid-palindrome/) | 双指针 + 大小写转换 | O(n) | O(1) |
| 136 | [Single Number](https://leetcode.com/problems/single-number/) | XOR 抵消 | O(n) | O(1) |
| 190 | [Reverse Bits](https://leetcode.com/problems/reverse-bits/) | 32 次移位拼装 | O(1) | O(1) |
| 191 | [Number of 1 Bits](https://leetcode.com/problems/number-of-1-bits/) | `n &= n - 1` | O(k) | O(1) |
| 198 | [House Robber](https://leetcode.com/problems/house-robber/) | 两个滚动变量 DP | O(n) | O(1) |
| 206 | [Reverse Linked List](https://leetcode.com/problems/reverse-linked-list/) | 三指针迭代 | O(n) | O(1) |
| 242 | [Valid Anagram](https://leetcode.com/problems/valid-anagram/) | 26 字母计数抵消 | O(n) | O(1) |
| 268 | [Missing Number](https://leetcode.com/problems/missing-number/) | 下标与元素整体异或 | O(n) | O(1) |
| 283 | [Move Zeroes](https://leetcode.com/problems/move-zeroes/) | 双指针前移 + 尾部清零 | O(n) | O(1) |
| 344 | [Reverse String](https://leetcode.com/problems/reverse-string/) | 双指针交换字节 | O(n) | O(1) |
| 383 | [Ransom Note](https://leetcode.com/problems/ransom-note/) | 字母计数消耗 | O(n+m) | O(1) |
| 392 | [Is Subsequence](https://leetcode.com/problems/is-subsequence/) | 双指针顺序匹配 | O(n) | O(1) |
| 485 | [Max Consecutive Ones](https://leetcode.com/problems/max-consecutive-ones/) | 扫描连续 1 | O(n) | O(1) |
| 557 | [Reverse Words in a String III](https://leetcode.com/problems/reverse-words-in-a-string-iii/) | 原地逐词反转 | O(n) | O(1) |
| 704 | [Binary Search](https://leetcode.com/problems/binary-search/) | 标准二分 | O(log n) | O(1) |
| 709 | [To Lower Case](https://leetcode.com/problems/to-lower-case/) | 原地 ASCII 转换 | O(n) | O(1) |
| 876 | [Middle of the Linked List](https://leetcode.com/problems/middle-of-the-linked-list/) | 快慢指针 | O(n) | O(1) |
| 912 | [Sort an Array](https://leetcode.com/problems/sort-an-array/) | 原地堆排序 | O(n log n) | O(1) |
| 977 | [Squares of a Sorted Array](https://leetcode.com/problems/squares-of-a-sorted-array/) | 双指针从两端填平方 | O(n) | O(n) |
| 1342 | [Number of Steps to Reduce a Number to Zero](https://leetcode.com/problems/number-of-steps-to-reduce-a-number-to-zero/) | 偶数除 2、奇数减 1 | O(log n) | O(1) |
| 1480 | [Running Sum of 1d Array](https://leetcode.com/problems/running-sum-of-1d-array/) | 原地前缀和 | O(n) | O(1) |
| 1528 | [Shuffle String](https://leetcode.com/problems/shuffle-string/) | 按 indices 重排字符串 | O(n) | O(n) |
| 1662 | [Check If Two String Arrays are Equivalent](https://leetcode.com/problems/check-if-two-string-arrays-are-equivalent/) | 拼接后逐字节比较 | O(n+m) | O(n+m) |
| 1672 | [Richest Customer Wealth](https://leetcode.com/problems/richest-customer-wealth/) | 逐行求和取最大 | O(m·n) | O(1) |
| 1684 | [Count the Number of Consistent Strings](https://leetcode.com/problems/count-the-number-of-consistent-strings/) | allowed 查找表 | O(total chars) | O(1) |
| 1816 | [Truncate Sentence](https://leetcode.com/problems/truncate-sentence/) | 定位第 k 个空格并截断 | O(n) | O(1) |
| 1832 | [Check if the Sentence Is Pangram](https://leetcode.com/problems/check-if-the-sentence-is-pangram/) | 26 字母出现标记 | O(n) | O(1) |
| 1920 | [Build Array from Permutation](https://leetcode.com/problems/build-array-from-permutation/) | result[i] = nums[nums[i]] | O(n) | O(n) |
| 1929 | [Concatenation of Array](https://leetcode.com/problems/concatenation-of-array/) | 复制两遍到结果数组 | O(n) | O(n) |
| 2235 | [Add Two Integers](https://leetcode.com/problems/add-two-integers/) | 参数直接相加 | O(1) | O(1) |
| 2236 | [Root Equals Sum of Children](https://leetcode.com/problems/root-equals-sum-of-children/) | 左右子结点 val 求和比较 | O(1) | O(1) |
| 169 | [Majority Element](https://leetcode.com/problems/majority-element/) | Boyer-Moore 投票 | O(n) | O(1) |
| 338 | [Counting Bits](https://leetcode.com/problems/counting-bits/) | DP：bits[i] = bits[i>>1] + (i&1) | O(n) | O(n) |
| 367 | [Valid Perfect Square](https://leetcode.com/problems/valid-perfect-square/) | 64 位二分平方根 | O(log n) | O(1) |
| 389 | [Find the Difference](https://leetcode.com/problems/find-the-difference/) | 全部字符异或 | O(n) | O(1) |
| 448 | [Find All Numbers Disappeared in an Array](https://leetcode.com/problems/find-all-numbers-disappeared-in-an-array/) | 标记数组 + 收集缺失值 | O(n) | O(n) |
| 461 | [Hamming Distance](https://leetcode.com/problems/hamming-distance/) | 异或 + popcount | O(k) | O(1) |
| 476 | [Number Complement](https://leetcode.com/problems/number-complement/) | BSR 构造全 1 掩码 | O(1) | O(1) |
| 520 | [Detect Capital](https://leetcode.com/problems/detect-capital/) | 大写计数 + 首字母判断 | O(n) | O(1) |
| 605 | [Can Place Flowers](https://leetcode.com/problems/can-place-flowers/) | 贪心种花 | O(n) | O(1) |
| 657 | [Robot Return to Origin](https://leetcode.com/problems/robot-return-to-origin/) | 统计二维位移 | O(n) | O(1) |
| 693 | [Binary Number with Alternating Bits](https://leetcode.com/problems/binary-number-with-alternating-bits/) | n ^ (n>>1) 全 1 判定 | O(1) | O(1) |
| 700 | [Search in a Binary Search Tree](https://leetcode.com/problems/search-in-a-binary-search-tree/) | BST 迭代查找 | O(h) | O(1) |
| 724 | [Find Pivot Index](https://leetcode.com/problems/find-pivot-index/) | 总和 + 左侧和 | O(n) | O(1) |
| 747 | [Largest Number At Least Twice of Others](https://leetcode.com/problems/largest-number-at-least-twice-of-others/) | 最大值 + 次大值 | O(n) | O(1) |
| 771 | [Jewels and Stones](https://leetcode.com/problems/jewels-and-stones/) | 嵌套字符比较 | O(j·s) | O(1) |
| 349 | [Intersection of Two Arrays](https://leetcode.com/problems/intersection-of-two-arrays/) | 标记数组去重 | O(n+m) | O(1) |
| 350 | [Intersection of Two Arrays II](https://leetcode.com/problems/intersection-of-two-arrays-ii/) | 计数数组消耗 | O(n+m) | O(1) |
| 414 | [Third Maximum Number](https://leetcode.com/problems/third-maximum-number/) | 维护前三不同值 | O(n) | O(1) |
| 441 | [Arranging Coins](https://leetcode.com/problems/arranging-coins/) | 64 位二分 | O(log n) | O(1) |
| 492 | [Construct the Rectangle](https://leetcode.com/problems/construct-the-rectangle/) | 从 sqrt 向下找因子 | O(sqrt(area)) | O(1) |
| 496 | [Next Greater Element I](https://leetcode.com/problems/next-greater-element-i/) | 线性查找 + 向右扫描 | O(n·m) | O(n) |
| 575 | [Distribute Candies](https://leetcode.com/problems/distribute-candies/) | 不同种类计数 | O(n) | O(1) |
| 645 | [Set Mismatch](https://leetcode.com/problems/set-mismatch/) | 频次统计找重缺 | O(n) | O(n) |
| 674 | [Longest Continuous Increasing Subsequence](https://leetcode.com/problems/longest-continuous-increasing-subsequence/) | 扫描连续递增 | O(n) | O(1) |
| 682 | [Baseball Game](https://leetcode.com/problems/baseball-game/) | 数组模拟栈 + 总分 | O(n) | O(n) |
| 717 | [1-bit and 2-bit Characters](https://leetcode.com/problems/1-bit-and-2-bit-characters/) | 按编码规则跳转 | O(n) | O(1) |
| 744 | [Find Smallest Letter Greater Than Target](https://leetcode.com/problems/find-smallest-letter-greater-than-target/) | 二分 + 回绕 | O(log n) | O(1) |
| 746 | [Min Cost Climbing Stairs](https://leetcode.com/problems/min-cost-climbing-stairs/) | 滚动 DP | O(n) | O(1) |
| 766 | [Toeplitz Matrix](https://leetcode.com/problems/toeplitz-matrix/) | 左上角相邻比较 | O(m·n) | O(1) |
| 896 | [Monotonic Array](https://leetcode.com/problems/monotonic-array/) | 递增/递减双标志 | O(n) | O(1) |
| 226 | [Invert Binary Tree](https://leetcode.com/problems/invert-binary-tree/) | 递归交换左右子树 | O(n) | O(h) |
| 231 | [Power of Two](https://leetcode.com/problems/power-of-two/) | n & (n-1) 判定 | O(1) | O(1) |
| 258 | [Add Digits](https://leetcode.com/problems/add-digits/) | 数根公式 | O(1) | O(1) |
| 263 | [Ugly Number](https://leetcode.com/problems/ugly-number/) | 反复除以 2/3/5 | O(log n) | O(1) |
| 292 | [Nim Game](https://leetcode.com/problems/nim-game/) | n % 4 != 0 | O(1) | O(1) |
| 326 | [Power of Three](https://leetcode.com/problems/power-of-three/) | 反复除以 3 | O(log n) | O(1) |
| 342 | [Power of Four](https://leetcode.com/problems/power-of-four/) | 2 的幂 + 偶数位掩码 | O(1) | O(1) |
| 345 | [Reverse Vowels of a String](https://leetcode.com/problems/reverse-vowels-of-a-string/) | 双指针交换元音 | O(n) | O(1) |
| 387 | [First Unique Character in a String](https://leetcode.com/problems/first-unique-character-in-a-string/) | 26 字母计数 | O(n) | O(1) |
| 409 | [Longest Palindrome](https://leetcode.com/problems/longest-palindrome/) | 偶数对 + 一个中心 | O(n) | O(1) |
| 415 | [Add Strings](https://leetcode.com/problems/add-strings/) | 逐位相加后反转 | O(n) | O(n) |
| 434 | [Number of Segments in a String](https://leetcode.com/problems/number-of-segments-in-a-string/) | 空格到非空格计数 | O(n) | O(1) |
| 463 | [Island Perimeter](https://leetcode.com/problems/island-perimeter/) | 4 边减去重复邻边 | O(m·n) | O(1) |
| 504 | [Base 7](https://leetcode.com/problems/base-7/) | 除 7 取余后反转 | O(log n) | O(1) |
| 507 | [Perfect Number](https://leetcode.com/problems/perfect-number/) | 枚举到 sqrt 累加因子 | O(sqrt(n)) | O(1) |
| 509 | [Fibonacci Number](https://leetcode.com/problems/fibonacci-number/) | 迭代斐波那契 | O(n) | O(1) |
| 521 | [Longest Uncommon Subsequence I](https://leetcode.com/problems/longest-uncommon-subsequence-i/) | 相等返回 -1，否则较长长度 | O(n) | O(1) |
| 551 | [Student Attendance Record I](https://leetcode.com/problems/student-attendance-record-i/) | A 计数 + 连续 L 计数 | O(n) | O(1) |
| 598 | [Range Addition II](https://leetcode.com/problems/range-addition-ii/) | 所有操作交集 | O(k) | O(1) |
| 617 | [Merge Two Binary Trees](https://leetcode.com/problems/merge-two-binary-trees/) | 递归合并并复用 root1 | O(n) | O(h) |
| 234 | [Palindrome Linked List](https://leetcode.com/problems/palindrome-linked-list/) | 复制到数组后双指针 | O(n) | O(n) |
| 237 | [Delete Node in a Linked List](https://leetcode.com/problems/delete-node-in-a-linked-list/) | 复制后继结点并跳过 | O(1) | O(1) |
| 404 | [Sum of Left Leaves](https://leetcode.com/problems/sum-of-left-leaves/) | 递归判断左叶子 | O(n) | O(h) |
| 405 | [Convert a Number to Hexadecimal](https://leetcode.com/problems/convert-a-number-to-hexadecimal/) | 32 位取低 4 位后反转 | O(1) | O(1) |
| 559 | [Maximum Depth of N-ary Tree](https://leetcode.com/problems/maximum-depth-of-n-ary-tree/) | 递归所有子树取最大 | O(n) | O(h) |
| 628 | [Maximum Product of Three Numbers](https://leetcode.com/problems/maximum-product-of-three-numbers/) | 最大三个 vs 最大乘两个最小 | O(n) | O(1) |
| 633 | [Sum of Square Numbers](https://leetcode.com/problems/sum-of-square-numbers/) | 双指针 + 64 位平方和 | O(sqrt(c)) | O(1) |
| 680 | [Valid Palindrome II](https://leetcode.com/problems/valid-palindrome-ii/) | 双指针 + 一次跳过 | O(n) | O(1) |
| 762 | [Prime Number of Set Bits in Binary Representation](https://leetcode.com/problems/prime-number-of-set-bits-in-binary-representation/) | popcount + 质数位掩码 | O(n log n) | O(1) |
| 844 | [Backspace String Compare](https://leetcode.com/problems/backspace-string-compare/) | 栈处理退格后比较 | O(n+m) | O(n+m) |
| 561 | [Array Partition](https://leetcode.com/problems/array-partition/) | 计数排序后取偶数下标 | O(n+V) | O(V) |
| 665 | [Non-decreasing Array](https://leetcode.com/problems/non-decreasing-array/) | 一次贪心修改 | O(n) | O(1) |
| 671 | [Second Minimum Node In a Binary Tree](https://leetcode.com/problems/second-minimum-node-in-a-binary-tree/) | 遍历找严格大于根的最小值 | O(n) | O(n) |
| 696 | [Count Binary Substrings](https://leetcode.com/problems/count-binary-substrings/) | 相邻分组长度取 min | O(n) | O(1) |
| 697 | [Degree of an Array](https://leetcode.com/problems/degree-of-an-array/) | 首次/最后位置 + 频次 | O(n+V) | O(V) |
| 728 | [Self Dividing Numbers](https://leetcode.com/problems/self-dividing-numbers/) | 逐位整除检查 | O(n log n) | O(1) |
| 806 | [Number of Lines To Write String](https://leetcode.com/problems/number-of-lines-to-write-string/) | 模拟 100 宽度换行 | O(n) | O(1) |
| 821 | [Shortest Distance to a Character](https://leetcode.com/problems/shortest-distance-to-a-character/) | 左右两遍扫描 | O(n) | O(n) |
| 836 | [Rectangle Overlap](https://leetcode.com/problems/rectangle-overlap/) | 两个区间都相交 | O(1) | O(1) |
| 860 | [Lemonade Change](https://leetcode.com/problems/lemonade-change/) | 贪心找零 | O(n) | O(1) |
| 905 | [Sort Array By Parity](https://leetcode.com/problems/sort-array-by-parity/) | 双指针交换奇偶 | O(n) | O(1) |
| 908 | [Smallest Range I](https://leetcode.com/problems/smallest-range-i/) | max(0, max-min-2k) | O(n) | O(1) |
| 917 | [Reverse Only Letters](https://leetcode.com/problems/reverse-only-letters/) | 双指针只交换字母 | O(n) | O(1) |
| 922 | [Sort Array By Parity II](https://leetcode.com/problems/sort-array-by-parity-ii/) | 奇偶下标双指针交换 | O(n) | O(1) |
| 941 | [Valid Mountain Array](https://leetcode.com/problems/valid-mountain-array/) | 先升后降 | O(n) | O(1) |
| 961 | [N-Repeated Element in Size 2N Array](https://leetcode.com/problems/n-repeated-element-in-size-2n-array/) | 标记数组找重复 | O(n) | O(V) |
| 965 | [Univalued Binary Tree](https://leetcode.com/problems/univalued-binary-tree/) | 迭代检查所有结点同值 | O(n) | O(n) |
| 997 | [Find the Town Judge](https://leetcode.com/problems/find-the-town-judge/) | 入度 - 出度 = n-1 | O(n+m) | O(n) |
| 1009 | [Complement of Base 10 Integer](https://leetcode.com/problems/complement-of-base-10-integer/) | 全 1 掩码异或 | O(1) | O(1) |
| 1108 | [Defanging an IP Address](https://leetcode.com/problems/defanging-an-ip-address/) | 替换 '.' 为 "[.]" | O(n) | O(n) |

### 早期遗留补齐·二十（0148–0700 区间，共 29 题，NASM 与 GAS 同批同步）

新增题号与核心思路：

0148 排序链表（自底向上归并）、0372 超级次方（指数从高位取模累乘）、0394 字符串解码（两根栈：重复次数 + 已展开片段）、0436 寻找右区间（按下标排序 + 二分找左端点）、0452 引爆气球（按右端点排序贪心）、0454 四数相加 II（两两求和 + 哈希表配对）、0457 环形数组循环（每起点走一遍并标记访问）、0458 可怜的小猪（pow 底数累乘找最小 k 使 (k+1)^pigs ≥ buckets）、0491 非递减子序列（DFS + 同层逐值去重）、0508 出现次数最多的子树和（后序求子树和 + 计数表）、0556 下一个更大元素 III（数位从右找升点、交换后反转后缀）、0576 出界路径数（三维滚动 DP 取模）、0581 最短无序连续子数组（双指针确定边界）、0583 两个字符串的删除操作（最长公共子序列换算）、0599 两个列表的最小索引和（首表建下标表 + 单遍扫描）、0600 不含连续 1 的非负整数（按位 DP 走 0/1 双状态）、0606 根据二叉树创建字符串（递归拼接 + 左空右存时补空括号）、0621 任务调度器（最大频次构造）、0646 最长数对链（按右端点排序贪心）、0647 回文子串（2n-1 个中心扩展）、0650 只有两个键的键盘（因数 DP）、0662 二叉树最大宽度（层序 + 完全二叉树下标相对化）、0669 修剪二叉搜索树（越界单边下滑 + 区间内递归）、0673 最长递增子序列的个数（len/cnt 双状态 DP）、0687 最长同值路径（后序返回单边向下长度）、0695 岛屿的最大面积（扁平下标 + 显式栈四向 flood fill）、0696 计数二进制子串（相邻连续段取 min 累加）、0697 数组的度（首次/末次下标 + 计数）、0700 二叉搜索树中的搜索（按有序性单路下滑）。

| 批次 | 题号范围 | 题数 | CI |
|------|----------|------|----|
| 早期遗留补齐·二十 | 0148–0700 | 29 | 通过 |

### 第二十四批（0131–0637，共 11 题，NASM 与 GAS 同批同步）

新增题号与核心思路：

0131 分割回文串（回溯枚举回文前缀 + 静态路径池）、0306 累加数（枚举前两段切分点 + 逐位字符串加法校验）、0395 至少有 K 个重复字符的最长子串（分治 + 频次桶切分）、0473 火柴拼正方形（降序排序 + DFS 装四条边）、0483 最小好进制（枚举位数 m 后二分底数 k，mulq 判溢出）、0517 超级洗衣机（前缀和与单机搬运量取双下界最大）、0529 扫雷游戏（8 邻域洪水填充）、0554 砖墙（每行前缀和统计缝隙位置 + qsort 求众数）、0593 有效的正方形（六条平方距离排序后三条判据）、0623 在二叉树中增加一行（DFS 到目标层上一层插入新节点）、0637 二叉树的层平均值（层序队列 + 逐层求均值）。

| 批次 | 题号范围 | 题数 | CI |
|------|----------|------|----|
| 第二十四批 | 0131–0637 | 11 | 通过 |

### 第二十五批（0236–0440，共 6 题，NASM 与 GAS 同批同步）

新增题号与核心思路：

0236 二叉树的最近公共祖先（后序递归：左右递归结果双非空则当前结点即 LCA）、0275 H 指数 II（左闭右开二分首个 citations[mid] ≥ n-mid）、0391 完美矩形（角点异或校验 + 面积与外包框一致性）、0417 太平洋大西洋水流（两轮反向多源 DFS + 显式栈）、0429 N 叉树的层序遍历（两遍 DFS 统计层数与列宽后一次性回填）、0440 字典序第 k 小数（十叉树前缀计数 + 逐位下降）。

| 批次 | 题号范围 | 题数 | CI |
|------|----------|------|----|
| 第二十五批 | 0236–0440 | 6 | 通过 |

### 第二十六批（0589–3033，共 8 题，NASM 与 GAS 同批同步）

新增题号与核心思路：

0589 N 叉树的前序遍历（静态缓冲区 + 递归先写自身再遍历 children）、0590 N 叉树的后序遍历（先遍历 children 再追加自身）、0653 两数之和 IV（中序展开为有序数组 + 双指针）、0661 图片平滑器（3×3 邻域裁剪求和后整除，逐行 malloc）、1758 生成交替二进制字符串的最少操作（分别统计与 0101… / 1010… 的差异取较小）、1886 判断矩阵经轮转后是否一致（原地顺时针旋转 90° 最多比较四次）、2644 求最大整除分数（逐除数试除计分，同分取更小除数）、3033 修改矩阵（按列求最大值后把 -1 替换为该列最大值）。

| 批次 | 题号范围 | 题数 | CI |
|------|----------|------|----|
| 第二十六批 | 0589–3033 | 8 | 通过 |
### 第二十七批（0592–0654，共 5 题，NASM 与 GAS 同批同步）

新增题号与核心思路：

0592 分数加减运算（逐项解析分子分母，通分累加后用欧几里得算法约分，末尾按整数/分数格式化输出）、0624 数组列表中的最大距离（维护最小与次小首元素、最大与次大尾元素，前两者同源时取次值）、0640 求解方程（把方程整理成 A·x + B = 0，按 A 是否为 0 及 B 是否为 0 分出唯一解、无穷解、无解）、0648 单词替换（按空格切词，对每个词在词典中找最长匹配前缀但取最短词根，未命中则原样拷贝）、0654 最大二叉树（区间内线性找最大值作根，递归左右子区间）。

| 批次 | 题号范围 | 题数 | CI |
|------|----------|------|----|
| 第二十七批 | 0592–0654 | 5 | 通过 |
### 早期遗留题补齐（NASM + GAS 同步）

下面 93 道是回填的低题号免费题，NASM 与 GAS 两侧实现与测试一一对应：

| # | 题目 | 汇编实现要点 | 时间 | 空间 |
|---|------|--------------|------|------|
| 3 | [Longest Substring Without Repeating Characters](https://leetcode.com/problems/longest-substring-without-repeating-characters/) | 滑动窗口 + 256 项 `last[]` | O(n) | O(1) |
| 4 | [Median of Two Sorted Arrays](https://leetcode.com/problems/median-of-two-sorted-arrays/) | 双指针只走到中位位置 + `cvtsi2sd`/`divsd` | O(m+n) | O(1) |
| 5 | [Longest Palindromic Substring](https://leetcode.com/problems/longest-palindromic-substring/) | 中心扩展（奇/偶两种中心） | O(n²) | O(1) |
| 6 | [Zigzag Conversion](https://leetcode.com/problems/zigzag-conversion/) | 按周期 `2·numRows-2` 逐行取值 | O(n) | O(n) |
| 8 | [String to Integer (atoi)](https://leetcode.com/problems/string-to-integer-atoi/) | 64 位累加 + 按符号钳制 | O(n) | O(1) |
| 10 | [Regular Expression Matching](https://leetcode.com/problems/regular-expression-matching/) | 21×21 静态 DP 表 | O(n·m) | O(n·m) |
| 12 | [Integer to Roman](https://leetcode.com/problems/integer-to-roman/) | 13 项降序贪心表 | O(1) | O(1) |
| 16 | [3Sum Closest](https://leetcode.com/problems/3sum-closest/) | 排序副本 + 双指针夹逼 | O(n²) | O(n) |
| 22 | [Generate Parentheses](https://leetcode.com/problems/generate-parentheses/) | 回溯先 `(` 后 `)`，`malloc` 出串 | O(卡特兰数·n) | O(n) |
| 29 | [Divide Two Integers](https://leetcode.com/problems/divide-two-integers/) | 64 位绝对值 + 移位减法 | O(log²n) | O(1) |
| 31 | [Next Permutation](https://leetcode.com/problems/next-permutation/) | 从右找升点、交换后反转后缀 | O(n) | O(1) |
| 32 | [Longest Valid Parentheses](https://leetcode.com/problems/longest-valid-parentheses/) | 下标栈 + `-1` 哨兵 | O(n) | O(n) |
| 36 | [Valid Sudoku](https://leetcode.com/problems/valid-sudoku/) | 行/列/宫各一个 27×dword 位掩码 | O(1) | O(1) |
| 38 | [Count and Say](https://leetcode.com/problems/count-and-say/) | 两个 4.5KB 缓冲轮换做 RLE | O(结果长度) | O(结果长度) |
| 45 | [Jump Game II](https://leetcode.com/problems/jump-game-ii/) | 分层贪心（`curEnd`/`farthest`） | O(n) | O(1) |
| 46 | [Permutations](https://leetcode.com/problems/permutations/) | 交换法回溯 + `malloc` 出排列 | O(n!·n) | O(n) |
| 48 | [Rotate Image](https://leetcode.com/problems/rotate-image/) | 先转置再逐行反转，原地 | O(n²) | O(1) |
| 40 | [Combination Sum II](https://leetcode.com/problems/combination-sum-ii/) | 排序副本 + DFS 只用一次、同层去重 + 剩余和剪枝 | O(2^n) | O(n) |
| 43 | [Multiply Strings](https://leetcode.com/problems/multiply-strings/) | 竖式乘法累加 `res[i+j+1]` + 倒序进位去前导零 | O(m·n) | O(m+n) |
| 44 | [Wildcard Matching](https://leetcode.com/problems/wildcard-matching/) | 两行滚动 DP + 每行交换行指针 | O(n·m) | O(m) |
| 65 | [Valid Number](https://leetcode.com/problems/valid-number/) | 9 状态 DFA，接受态 2/3/5/8 | O(n) | O(1) |
| 87 | [Scramble String](https://leetcode.com/problems/scramble-string/) | 31³ 记忆化 + 枚举切点比较两种拼法 | O(n⁴) | O(n³) |
| 49 | [Group Anagrams](https://leetcode.com/problems/group-anagrams/) | 26 字母计数签名分组 + 一次性 malloc 结果 | O(n·26·L) | O(n) |
| 51 | [N-Queens](https://leetcode.com/problems/n-queens/) | 按行回溯 + 列/双斜线标记，按列号生成棋盘 | O(n!) | O(n²) |
| 68 | [Text Justification](https://leetcode.com/problems/text-justification/) | 贪心装词 + 空格均分（余数给前几段） | O(总字符数) | O(总字符数) |
| 76 | [Minimum Window Substring](https://leetcode.com/problems/minimum-window-substring/) | 需求/已有计数 + formed 计数滑窗 | O(n+m) | O(1) |
| 85 | [Maximal Rectangle](https://leetcode.com/problems/maximal-rectangle/) | 逐行柱高 + 单调栈求最大矩形 | O(m·n) | O(n) |
| 90 | [Subsets II](https://leetcode.com/problems/subsets-ii/) | 排序副本 + DFS 同层跳跃去重 | O(n·2^n) | O(n·2^n) |
| 93 | [Restore IP Addresses](https://leetcode.com/problems/restore-ip-addresses/) | 4 段回溯 + 前导零/255/剩余位数剪枝 | O(3^4) | O(1) |
| 99 | [Recover Binary Search Tree](https://leetcode.com/problems/recover-binary-search-tree/) | 中序取指针数组 + 找首末逆序对交换值 | O(n) | O(n) |
| 102 | [Binary Tree Level Order Traversal](https://leetcode.com/problems/binary-tree-level-order-traversal/) | 双队列逐层 BFS + `malloc` 行数组 | O(n) | O(n) |
| 103 | [Binary Tree Zigzag Level Order Traversal](https://leetcode.com/problems/binary-tree-zigzag-level-order-traversal/) | BFS + 奇偶层就地反转 | O(n) | O(n) |
| 105 | [Construct Binary Tree from Preorder and Inorder](https://leetcode.com/problems/construct-binary-tree-from-preorder-and-inorder-traversal/) | 前序首元为根 + 中序切分区间递归 | O(n·h) | O(h) |
| 106 | [Construct Binary Tree from Inorder and Postorder](https://leetcode.com/problems/construct-binary-tree-from-inorder-and-postorder-traversal/) | 后序末元为根 + 中序切分区间递归 | O(n·h) | O(h) |
| 107 | [Binary Tree Level Order Traversal II](https://leetcode.com/problems/binary-tree-level-order-traversal-ii/) | 自顶向下 BFS 后整体反转行序 | O(n) | O(n) |
| 109 | [Convert Sorted List to Binary Search Tree](https://leetcode.com/problems/convert-sorted-list-to-binary-search-tree/) | 按长度取中点递归 + 顺序走链定位 | O(n·log n) | O(log n) |
| 113 | [Path Sum II](https://leetcode.com/problems/path-sum-ii/) | DFS 回溯路径栈 + 叶子和判断 | O(n·h) | O(h) |
| 114 | [Flatten Binary Tree to Linked List](https://leetcode.com/problems/flatten-binary-tree-to-linked-list/) | 后序递归返回尾节点原地拼接 | O(n) | O(h) |
| 115 | [Distinct Subsequences](https://leetcode.com/problems/distinct-subsequences/) | 一维 DP 倒序更新 `dp[j] += dp[j-1]` | O(n·m) | O(m) |
| 118 | [Pascal's Triangle](https://leetcode.com/problems/pascals-triangle/) | 逐行 `malloc`，首尾 1 中间相邻和 | O(n²) | O(n²) |
| 116 | [Populating Next Right Pointers in Each Node](https://leetcode.com/problems/populating-next-right-pointers-in-each-node/) | 分层 BFS + 同层 `next` 串联 | O(n) | O(n) |
| 117 | [Populating Next Right Pointers in Each Node II](https://leetcode.com/problems/populating-next-right-pointers-in-each-node-ii/) | 分层 BFS，子节点判空后入队 | O(n) | O(n) |
| 95 | [Unique Binary Search Trees II](https://leetcode.com/problems/unique-binary-search-trees-ii/) | 递归枚举根 + 记忆化 Catalan 计数预分配 | O(Catalan(n)·n) | O(Catalan(n)·n) |
| 124 | [Binary Tree Maximum Path Sum](https://leetcode.com/problems/binary-tree-maximum-path-sum/) | 后序递归返回单边最大增益（负值截断），每层更新全局最优 | O(n) | O(h) |
| 128 | [Longest Consecutive Sequence](https://leetcode.com/problems/longest-consecutive-sequence/) | 复制后 qsort + 线性扫描（重复值跳过） | O(n log n) | O(n) |
| 129 | [Sum Root to Leaf Numbers](https://leetcode.com/problems/sum-root-to-leaf-numbers/) | DFS 累加 val*10+node->val，叶子处求和 | O(n) | O(h) |
| 130 | [Surrounded Regions](https://leetcode.com/problems/surrounded-regions/) | 边界 'O' 洪水填充标 '#'，再统一翻面 | O(mn) | O(mn) |
| 132 | [Palindrome Partitioning II](https://leetcode.com/problems/palindrome-partitioning-ii/) | 回文子串表 + 一维 DP 求最少切割 | O(n²) | O(n²) |
| 134 | [Gas Station](https://leetcode.com/problems/gas-station/) | 一次扫描累计油量，负值即换起点 | O(n) | O(1) |
| 135 | [Candy](https://leetcode.com/problems/candy/) | 左右各扫一遍修正，再求和 | O(n) | O(n) |
| 142 | [Linked List Cycle II](https://leetcode.com/problems/linked-list-cycle-ii/) | Floyd 判圈 + 回到 head 同速求入环点 | O(n) | O(1) |
| 143 | [Reorder List](https://leetcode.com/problems/reorder-list/) | 找中点 + 反转后半段 + 交替拼接 | O(n) | O(1) |
| 147 | [Insertion Sort List](https://leetcode.com/problems/insertion-sort-list/) | 哑结点 + 线性找插入位置 | O(n²) | O(1) |
| 151 | [Reverse Words in a String](https://leetcode.com/problems/reverse-words-in-a-string/) | 尾部扫描单词写入静态缓冲，单空格连接 | O(n) | O(n) |
| 152 | [Maximum Product Subarray](https://leetcode.com/problems/maximum-product-subarray/) | 维护最大/最小结尾乘积，负数先交换 | O(n) | O(1) |
| 153 | [Find Minimum in Rotated Sorted Array](https://leetcode.com/problems/find-minimum-in-rotated-sorted-array/) | 二分：比较 mid 与 hi | O(log n) | O(1) |
| 154 | [Find Minimum in Rotated Sorted Array II](https://leetcode.com/problems/find-minimum-in-rotated-sorted-array-ii/) | 二分，相等时 hi-- | O(log n) | O(1) |
| 149 | [Max Points on a Line](https://leetcode.com/problems/max-points-on-a-line/) | 枚举点对求方向，叉积判定共线 | O(n³) | O(1) |
| 164 | [Maximum Gap](https://leetcode.com/problems/maximum-gap/) | 复制后 qsort，取相邻最大差 | O(n log n) | O(n) |
| 165 | [Compare Version Numbers](https://leetcode.com/problems/compare-version-numbers/) | 逐段解析数字比较，缺段按 0 | O(n) | O(1) |
| 166 | [Fraction to Recurring Decimal](https://leetcode.com/problems/fraction-to-recurring-decimal/) | 64 位长除法 + 余数哈希检测循环节 | O(len) | O(len) |
| 179 | [Largest Number](https://leetcode.com/problems/largest-number/) | 转字符串后按 a+b 与 b+a 排序拼接 | O(n log n) | O(n) |
| 199 | [Binary Tree Right Side View](https://leetcode.com/problems/binary-tree-right-side-view/) | 层序 BFS，取每层最后一个 | O(n) | O(n) |
| 216 | [Combination Sum III](https://leetcode.com/problems/combination-sum-iii/) | 枚举 1..9 的 512 个子集筛选 | O(2^9) | O(1) |
| 220 | [Contains Duplicate III](https://leetcode.com/problems/contains-duplicate-iii/) | 滑窗暴力，64 位差值绝对值 | O(n*k) | O(1) |
| 227 | [Basic Calculator II](https://leetcode.com/problems/basic-calculator-ii/) | term 累积乘除、result 累积加减 | O(n) | O(1) |
| 224 | [Basic Calculator](https://leetcode.com/problems/basic-calculator/) | 递归下降：表达式/项/括号/一元负号 | O(n) | O(n) |
| 228 | [Summary Ranges](https://leetcode.com/problems/summary-ranges/) | 扫描连续段，单点写数字、区间写 a->b | O(n) | O(n) |
| 257 | [Binary Tree Paths](https://leetcode.com/problems/binary-tree-paths/) | DFS 路径栈，叶子处格式化 a->b->c | O(n) | O(n) |
| 289 | [Game of Life](https://leetcode.com/problems/game-of-life/) | bit0 存原状态、bit1 存新状态，最后整体右移 | O(m·n) | O(1) |
| 299 | [Bulls and Cows](https://leetcode.com/problems/bulls-and-cows/) | 一次遍历统计 bulls，非 bull 位用 2×10 频次表求 cows | O(n) | O(1) |
| 412 | [Fizz Buzz](https://leetcode.com/problems/fizz-buzz/) | 15/3/5 整除判断，数字写静态缓冲 | O(n) | O(n) |
| 500 | [Keyboard Row](https://leetcode.com/problems/keyboard-row/) | 26 字母行号表，逐词校验同行 | O(总字符数) | O(n) |
| 506 | [Relative Ranks](https://leetcode.com/problems/relative-ranks/) | O(n²) 名次统计 + 奖牌串 | O(n²) | O(n) |

每道题的目录中包含：

- `solution.asm`：纯 NASM 实现，遵循 System V AMD64 ABI；
- `test.c`：C 测试驱动，覆盖边界与典型用例；
- `README.md`：思路与复杂度说明。

## 构建与测试

项目面向 **Linux x86-64**（使用 System V ABI）。Windows 原生 MSVC/MinGW 的调用约定不同，请在 WSL、Linux 容器或 Linux CI 中构建。

### CMake（推荐，与 CI 一致）

```bash
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build --parallel
ctest --test-dir build --output-on-failure
```

也可以使用预设：

```bash
cmake --preset linux-release
cmake --build --preset linux-release
ctest --preset linux-release
```

### 纯 nasm + gcc

```bash
bash scripts/test_local.sh
```

脚本会逐个编译 `problems/*/solution.asm` 与对应测试，并运行所有用例。

## 目录结构

```text
leetcode-asm/
├── CMakeLists.txt
├── CMakePresets.json
├── include/
│   └── leetcode.h              # 所有函数原型与链表/树结构
├── problems/
│   ├── 0001-two-sum/
│   │   ├── README.md
│   │   ├── solution.asm
│   │   └── test.c
│   └── ...
├── tests/
│   └── test_util.h             # CHECK 系列断言宏
├── scripts/
│   └── test_local.sh           # 不依赖 CMake 的本地构建脚本
├── docs/
│   └── design-notes.md         # 项目最初的设计笔记与学习路线
└── .github/
    └── workflows/
        └── ci.yml              # Ubuntu + NASM + CMake + CTest
```

## CI

`.github/workflows/ci.yml` 在每次 push / pull request 时执行：

1. `ubuntu-latest` 上安装 `nasm`、`cmake`、`build-essential`；
2. 配置并编译全部题目；
3. 通过 `ctest --output-on-failure` 运行所有测试。

## 学习路线

最初的设计笔记、适合汇编的题型、优化版本规划（C 参考实现 → 标量 ASM → 循环展开 → SIMD → 跨架构）保留在 [docs/design-notes.md](docs/design-notes.md)。

后续可以继续扩展：

- 更多数组/字符串/位运算/链表/树/图题目；
- C、ASM、SIMD 多版本性能对比；
- AVX2 / AVX-512 / AArch64 NEON / RISC-V 向量版本；
- 基准测试与性能报告。

### 第二十八批（0609–0972，共 29 题，NASM 与 GAS 同批同步）

新增题号与核心思路：

0609 在系统中查找重复文件（按内容签名分组，键为内容、值为拼接后的路径列表）、0636 函数的独占时间（日志栈，end 时结算自身并对父帧扣同一段时间）、0649 Dota2 参议院（两队列轮转，天辉/夜魇计数决定禁言）、0658 找到 K 个最接近的元素（二分定左界后整段拷贝）、0667 优美的排列 II（先 1,k+1,2,k,... 交替再顺序补齐）、0670 最大交换（记录每个数字最后出现位置，从右找首个可提升位）、0672 灯泡开关 II（按 n 与 presses 分类讨论）、0678 有效的括号字符串（双区间维护未匹配左括号上下界）、0684 冗余连接（并查集，第一条成环边即答案）、0686 重复叠加字符串匹配（叠加到长度足够后匹配，最多再看一次）、0688 骑士在棋盘上的概率（双缓冲 DP 逐 step 推进）、0808 分汤（记忆化搜索，n ≥ 4800 直接返回 1.0）、0811 子域名访问计数（逐级后缀 + 线性表累加）、0813 最大平均值和的分组（前缀和 + 二维 DP）、0816 模糊坐标（枚举切分点，两侧各生成整数/小数合法形式后笛卡尔组合）、0833 字符串中的查找与替换（下标匹配后替换为 target，无匹配逐字符拷贝）、0837 新 21 点（概率 DP + 后缀和滑窗）、0880 索引处的解码字符串（先按长度饱和定位，再反向剥离数字与字母）、0889 根据前序和后序遍历构造二叉树（前序次元在后序中定位切分左子树）、0898 子数组按位或操作（滚动去重集合，答案集合并）、0952 最大公因数排序的最大组件（最小质因子筛 + 按质因子并查集合并）、0954 二倍数对数组（按绝对值排序后哈希配对）、0955 删列造序 II（逐列检查字典序，标记已严格有序的行前缀）、0959 由斜杠划分区域（3×3 展开 + 连通块计数）、0963 最小面积矩形 II（枚举三点判直角，叉积求面积取最小）、0966 元音拼写检查器（大小写/元音通配三轮匹配）、0968 监控二叉树（后序状态 0/1/2，子结点有 0 则本结点放摄像头）、0971 翻转二叉树以匹配先序遍历（按 voyage 顺序递归，必要时交换左右子树）、0972 相等的有理数（解析整数/小数/循环节为分数后交叉相乘）。

| 批次 | 题号范围 | 题数 | CI |
|------|----------|------|----|
| 第二十八批 | 0609–0972 | 29 | 通过 |
| 第二十九批 | 0273–0698 | 29 | 通过 |

GAS 移植要点：`sym(%rip,%reg,4)` 不是合法基址+变址组合，必须先 `leaq sym(%rip),%rdx` 再用 `(%rdx,%rcx,4)`；浮点运算的目标一律是寄存器，`addsd` / `mulsd` 不能直接写内存；局部标签不能带前导零（`00:` 会被当成符号）；`incq` / `incl` 后缀须与寄存器宽度一致。
### 第二十九批（0273–0698，共 29 题，NASM 与 GAS 同批同步）

新增题号与核心思路：

0273 整数转换英文表示（按 10^9 分四位一组，组内百位 + 20 以内词表与十位词表拼接）、0282 给表达式添加运算符（DFS 携带当前值与上一个操作数，乘法用 (val-prev)+prev*x 回退）、0301 删除无效的括号（正反向各算多余左右括号数，DFS 剪枝后线性去重）、0315 计算右侧小于当前元素的个数（离散化 + 树状数组从右往左查询）、0321 拼接最大数（枚举 k1/k2 分配，单调栈取最大子序列后贪心合并）、0327 区间和的个数（前缀和归并分治 + 双指针统计跨区间下标差）、0332 重新安排行程（边按字典序插入排序后跑 Hierholzer 欧拉路径逆序还原）、0363 矩形区域不超过 K 的最大数值和（枚举行上下界 + 列前缀和二分插入）、0373 查找和最小的 K 对数字（受限扫描 + 大顶堆维护 k 个候选后原地转升序）、0399 除法求值（Floyd 传递闭包建比值矩阵，未知名或 0 值返回 -1.0）、0407 接雨水 II（以最矮边界为起点反复松弛至收敛）、0420 强密码检验器（按长度分三类，缺字符/三连重复替换数/超 20 删除补偿）、0466 统计重复个数（预处理段内消耗与匹配数，环形检测后整周期跳跃）、0472 连接词（双哈希 + 前缀 DP，判定能否由更短词拼接而成）、0479 最大回文数乘积（n ≤ 8 直接查表）、0480 滑动窗口的中位数（逐窗口 qsort 后取中位，偶数取相邻两项均值）、0493 翻转对（归并排序过程中统计 2*nums[j] < nums[i]）、0502 IPO（按资本门槛入堆，每轮取最大利润）、0514 自由之路（按 key 字符逐位 DP，环形距离取 min(|i-j|, m-|i-j|)）、0546 移除盒子（三维区间 DP，同色球合并后按 k 计分）、0552 学生出勤记录 II（A 次数 × 末尾连续 L 的 6 状态逐位转移）、0564 寻找最近的回文数（前缀镜像、±1 镜像与两种边界候选统一按 64 位整数比较）、0638 大礼包（需求向量 11 进制编码 + 记忆化搜索）、0652 寻找重复的子树（后序为子树编号，哈希表第二次出现才入结果）、0655 输出二叉树（递归求高后按中位填格，逐格生成字符串）、0659 将数组分成几个连续子序列（值计数 + 长度桶判定可行起点）、0690 员工的重要性（按下属 id 递归累加）、0692 前 K 个高频单词（频次降序、同频字典序，选择排序后取前 k）、0698 划分为 k 个等和子集（子集掩码 + 当前桶和记忆化，满桶归零）。

| 批次 | 题号范围 | 题数 | CI |
|------|----------|------|----|
| 第二十九批 | 0273–0698 | 29 | 通过 |

GAS 移植要点：0273 的词表用 `label: dq a,b,c` 加续行 `dq ...` 书写，转换后须把续行也变成 `.quad`，否则 `as` 报 `no such instruction`；0472 探测用的 `byte [rel htu472+rcx]` 在 intel 语法下不能写成 `[rip+sym+rcx]`，先 `lea rax,[rel htu472]` 再 `[rax+rcx]`；其余题目沿用已有转换规则即可逐份 `as --64` 通过。
## License

[MIT](LICENSE)








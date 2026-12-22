// Longest Substring Without Repeating Characters (LeetCode 3) - leetcode.com/problems/longest-substring-without-repeating-characters
// Approach: sliding window. Keep a set of the letters in the current window. For each right position, while the letter is already in the set, remove the left letter and move the left edge forward. Then add the new letter and update the best length.
// Time: O(n), since each letter is added once and removed at most once.
// Space: O(min(n, 26)), because the set only holds distinct letters. For lowercase English letters that is at most 26.

class Solution {
    func lengthOfLongestSubstring(_ s: String) -> Int {
        var seen = Set<Character>()
        let chars = Array(s)
        var left = 0
        var best = 0

        for right in 0..<chars.count {
            while seen.contains(chars[right]) {
                seen.remove(chars[left])
                left += 1
            }
            seen.insert(chars[right])
            best = max(best, seen.count)
        }

        return best
    }
}

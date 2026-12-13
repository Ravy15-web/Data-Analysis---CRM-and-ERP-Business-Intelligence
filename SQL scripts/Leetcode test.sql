/* LEETCODE queries I created out of fly with help, I have to understand them quickly */

CREATE FUNCTION getNthHighestSalary(@N INT) RETURNS INT AS
BEGIN
    RETURN (
     /* Write your T-SQL query statement below. */
    SELECT DISTINCT MAX(salary)     --MAX function forces a single "null" when nothing matches
        FROM (
        SELECT salary,
        DENSE_RANK() OVER(ORDER BY salary DESC) as ranking     --dense_rank ranks distinct values (giving the same values tied ranks)
        FROM Employee) t
    WHERE ranking = @N
    );
END

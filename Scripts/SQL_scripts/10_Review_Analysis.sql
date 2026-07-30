/*==============================================================================
                        OLIST CUSTOMER RETENTION ANALYSIS
==============================================================================

Phase      : SQL Analysis
File       : 10_Review_Analysis.sql

Purpose
-------
Analyze customer reviews to understand overall customer satisfaction,
review participation, and response efficiency across the Olist marketplace.

This analysis focuses on review-related business insights using SQL.
Trend analysis, sentiment analysis, statistical analysis, and hypothesis
testing will be performed in later phases.

==============================================================================

Contents

1. Review Score Distribution
2. Review Sentiment Distribution
3. Reviews Containing Written Feedback
4. Average Review Response Time

==============================================================================*/



/*==============================================================================
Analysis 1 : Review Score Distribution

Business Question
-----------------
How are customer review scores distributed across the marketplace?

Business Purpose
----------------
Understand the overall distribution of customer ratings and identify the
most frequently assigned review scores.

==============================================================================*/

SELECT
    review_score,
    COUNT(*) AS total_reviews
FROM order_reviews
GROUP BY review_score
ORDER BY review_score;






/*==============================================================================
Analysis 2 : Review Sentiment Distribution

Business Question
-----------------
How are customer reviews distributed across positive, neutral, and negative
sentiment groups?

Business Purpose
----------------
Summarize customer satisfaction into meaningful business categories for
executive reporting.

Review Classification
---------------------
Positive : Review Score 4–5
Neutral  : Review Score 3
Negative : Review Score 1–2

==============================================================================*/

SELECT
    CASE
        WHEN review_score >= 4 THEN 'Positive'
        WHEN review_score = 3 THEN 'Neutral'
        ELSE 'Negative'
    END AS review_sentiment,
    COUNT(*) AS total_reviews
FROM order_reviews
GROUP BY review_sentiment
ORDER BY total_reviews DESC;



/*==============================================================================
Analysis 3 : Reviews Containing Written Feedback

Business Question
-----------------
How many customers provide written comments along with their ratings?

Business Purpose
----------------
Measure customer engagement by identifying the proportion of reviews that
contain written feedback.

==============================================================================*/

SELECT
    COUNT(*) AS total_reviews,
    SUM(
        CASE
            WHEN review_comment_message IS NOT NULL
             AND review_comment_message <> ''
            THEN 1
            ELSE 0
        END
    ) AS reviews_with_comments,
    ROUND(
        SUM(
            CASE
                WHEN review_comment_message IS NOT NULL
                 AND review_comment_message <> ''
                THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS comment_percentage
FROM order_reviews;



/*==============================================================================
Analysis 4 : Average Review Response Time

Business Question
-----------------
How long does it take for customer reviews to receive a response?

Business Purpose
----------------
Evaluate the responsiveness of the marketplace toward customer feedback.

==============================================================================*/

SELECT
    ROUND(
        AVG(
            TIMESTAMPDIFF(
                HOUR,
                review_creation_date,
                review_answer_timestamp
            )
        ),
        2
    ) AS average_response_time_hours
FROM order_reviews;
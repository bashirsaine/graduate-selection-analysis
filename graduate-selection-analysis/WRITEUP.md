# Do grades predict who gets hired? Yes. Do they predict who is good? This data can't say.

*Bashir Saine · Analysis of 215 MBA graduates from one business school campus placement cycle*

At Nethermind, about 25,000 people applied for roughly 160 internship places in 2025. Every rule we used to narrow that pile carried a bet. When we asked for a top-ten university, we were betting the university said something about the person. Some of those bets paid off and some never got tested. I wanted to test one of them properly, so I took a public dataset of 215 MBA graduates and asked a simple question: which signals actually separated the people who got hired from the people who didn't?

## What the data shows

**School grades from age 16 were the strongest signal of all.** Of the 50 graduates who scored under 60% in their Class 10 exams, only 20% were placed. Of the 32 who scored 80% or more, every single one was placed. Ranked by that one old score, a placed candidate sat above an unplaced one 87% of the time (AUC 0.87).

**The test built for hiring barely moved the needle.** The college ran its own employability test. Its AUC was 0.57, close to a coin flip. Graduates who scored under 60% on it were placed at a higher rate (69%) than those who scored 60 to 69% (58%). Once grades were known, the test added nothing (p = 0.52).

**On its own, the most recent grade, the MBA itself, predicted almost nothing.** Placed and unplaced graduates averaged 62.6% and 61.6%. The qualification they had just finished, the one closest to the job, told an employer almost nothing about who they would hire.

**Work experience mattered a lot.** 87% of graduates with work experience were placed, against 60% without it.

**Grades stopped mattering the moment the offer was made.** Among the 148 who were placed, academic average and salary had a correlation of 0.05. Employers paid strong and weak students about the same.

**There is a gender gap worth watching.** Women were placed at 63%, men at 72%, and placed women earned less on average. The ratio of placement rates (0.88) passes the four-fifths rule, but once grades and work experience are held equal, women still had lower odds of placement (p = 0.055). In a sample this small that is a flag to investigate, not a finding to announce.

## Why I don't trust the headline

It is tempting to read "school grades predict placement" and build a screen on it. I think that would be a mistake, and the reason is the most useful thing in this analysis.

Many campus recruiters set a minimum grade before they will even interview someone. If they did that here, the 20% placement rate for low scorers is partly the recruiters' own rule echoing back. Grades predict placement because grades decided who was allowed to compete. That tells us what employers selected on. It says nothing about whether those people turned out to be good at the job.

The two signals that should have been closest to the work, a hiring test and the MBA grade, were the weakest. Either those measures are poorly designed, or the employers were not using them. Both are worth knowing.

## What I would test with real hiring data

Placement is the wrong finish line. The question that matters for any company hiring graduates is what predicts performance a year after they join. With a hiring system's data, I would:

1. **Link every selection signal to performance at 6 and 12 months.** Academic record, interview scores, any assessment. Then check which ones still predict once the others are known, as I did here with placement.
2. **Measure what each interview stage adds.** If a stage does not improve prediction on top of the stages before it, it costs candidates and interviewers time for nothing.
3. **Run an adverse impact check at every stage, not just the final offer,** so a gap can be traced to the exact step where it opens.
4. **Look for the people a grade screen would have cut** and track how the few who got through anyway perform. They are the cheapest test of whether the screen is right.

I did a smaller version of point 1 at Nethermind, where monthly performance ratings decided which interns we put forward for full-time roles, and 25% converted. This project is the same habit applied with more rigour: treat every hiring rule as a bet, and check whether it paid off.

## Limits

One school, 215 people, one placement cycle, and an unknown year. Placement is an outcome of selection, not a measure of performance. The salary figures are as reported in the dataset. Treat everything here as a method to apply to better data, not a conclusion about graduates in general.

**Data:** "Campus Recruitment" dataset, published on Kaggle. **Tools:** SQL (PostgreSQL and SQLite), Python (scikit-learn, statsmodels), Apache Superset.

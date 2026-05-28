// ============================================================
// IPL Performance Dashboard — Power Query (M Language)
// Data Cleaning & Transformation Steps
// ============================================================


// ---- Step 1: Load matches.csv ----
let
    Source = Csv.Document(
        File.Contents("data/matches.csv"),
        [Delimiter=",", Columns=18, Encoding=65001, QuoteStyle=QuoteStyle.None]
    ),
    #"Promoted Headers" = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),

    // Fix data types
    #"Changed Types" = Table.TransformColumnTypes(#"Promoted Headers", {
        {"id", Int64.Type},
        {"season", Int64.Type},
        {"date", type date},
        {"win_by_runs", Int64.Type},
        {"win_by_wickets", Int64.Type}
    }),

    // Remove null winner rows (tied/no-result matches)
    #"Removed Nulls" = Table.SelectRows(#"Changed Types",
        each [winner] <> null and [winner] <> ""
    ),

    // Add win_type column
    #"Added Win Type" = Table.AddColumn(#"Removed Nulls", "win_type", each
        if [win_by_runs] > 0 then "By Runs"
        else if [win_by_wickets] > 0 then "By Wickets"
        else "Tie / No Result"
    ),

    // Extract month for trend analysis
    #"Added Month" = Table.AddColumn(#"Added Win Type", "match_month",
        each Date.MonthName([date])
    )
in
    #"Added Month"


// ---- Step 2: Load deliveries.csv ----
let
    Source = Csv.Document(
        File.Contents("data/deliveries.csv"),
        [Delimiter=",", Columns=21, Encoding=65001]
    ),
    #"Promoted Headers" = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),

    #"Changed Types" = Table.TransformColumnTypes(#"Promoted Headers", {
        {"match_id", Int64.Type},
        {"inning", Int64.Type},
        {"over", Int64.Type},
        {"ball", Int64.Type},
        {"batsman_runs", Int64.Type},
        {"extra_runs", Int64.Type},
        {"total_runs", Int64.Type},
        {"is_wicket", Int64.Type}
    }),

    // Flag boundary balls
    #"Added Boundary" = Table.AddColumn(#"Changed Types", "is_boundary", each
        if [batsman_runs] = 4 or [batsman_runs] = 6 then 1 else 0
    ),

    // Flag sixes separately
    #"Added Six" = Table.AddColumn(#"Added Boundary", "is_six", each
        if [batsman_runs] = 6 then 1 else 0
    )

in
    #"Added Six"

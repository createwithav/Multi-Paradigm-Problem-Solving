(* Function to read command line arguments *)
let get_args () =
  let args = Array.to_list Sys.argv in
  match args with
  | _ :: t -> List.map int_of_string t
  | [] -> []

(* Calculate Mean *)
let mean lst =
  let sum = List.fold_left ( + ) 0 lst in
  float_of_int sum /. float_of_int (List.length lst)

(* Calculate Median *)
let median lst =
  let sorted_lst = List.sort compare lst in
  let len = List.length sorted_lst in
  if len = 0 then 0.0
  else if len mod 2 = 1 then
    float_of_int (List.nth sorted_lst (len / 2))
  else
    let mid1 = List.nth sorted_lst ((len / 2) - 1) in
    let mid2 = List.nth sorted_lst (len / 2) in
    float_of_int (mid1 + mid2) /. 2.0

(* Calculate Mode *)
let mode lst =
  let sorted_lst = List.sort compare lst in
  
  let rec count_occurrences acc current_count max_count mode_val lst =
    match lst with
    | [] -> mode_val
    | [x] -> 
        if current_count + 1 > max_count then x else mode_val
    | x :: y :: rest ->
        if x = y then
          count_occurrences acc (current_count + 1) max_count mode_val (y :: rest)
        else
          if current_count + 1 > max_count then
            count_occurrences [] 0 (current_count + 1) x (y :: rest)
          else
            count_occurrences [] 0 max_count mode_val (y :: rest)
  in
  match sorted_lst with
  | [] -> 0
  | x :: _ -> count_occurrences [] 0 0 x sorted_lst

(* Re-implementing mode for clarity and correctness *)
module IntMap = Map.Make(Int)

let mode_better lst =
  let counts = List.fold_left (fun acc x ->
    let count = match IntMap.find_opt x acc with
      | Some c -> c + 1
      | None -> 1
    in
    IntMap.add x count acc
  ) IntMap.empty lst in
  
  IntMap.fold (fun key count (max_key, max_count) ->
    if count > max_count then (key, count) else (max_key, max_count)
  ) counts (0, 0) |> fst

let () =
  let nums = get_args () in
  if nums = [] then
    Printf.printf "Usage: %s <int1> <int2> ...\n" Sys.argv.(0)
  else
    let mean_val = mean nums in
    let median_val = median nums in
    let mode_val = mode_better nums in
    
    Printf.printf "Mean: %.2f\n" mean_val;
    Printf.printf "Median: %.2f\n" median_val;
    Printf.printf "Mode: %d\n" mode_val

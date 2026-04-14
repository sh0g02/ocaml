let read_all () =
  let buf = Buffer.create 4096 in
  (try
     while true do
       Buffer.add_string buf (input_line stdin);
       Buffer.add_char buf '\n'
     done
   with End_of_file -> ());
  Buffer.contents buf

let tokens =
  read_all ()
  |> String.split_on_char ' '
  |> List.map (String.split_on_char '\n')
  |> List.flatten
  |> List.filter (fun s -> s <> "")

let idx = ref 0

let next () =
  let v = List.nth tokens !idx in
  incr idx;
  v

let next_int () = int_of_string (next ())
let next_int64 () = Int64.of_string (next ())
let next_float () = float_of_string (next ())

let () =
  let n = next_int () in
  let sum = ref 0 in
  let max_value = ref min_int in
  for _ = 1 to n do
    let x = next_int () in
    sum := !sum + x;
    max_value := max !max_value x
  done;
  Printf.printf "%d %d\n" !sum !max_value

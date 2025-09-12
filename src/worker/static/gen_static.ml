#use "topfind" ;;

let iter_cmi ~f dir_handle =
  let files = Sys.readdir dir_handle in
  Array.iter (fun file ->
    if Filename.extension file = ".cmi" then
      f file) files

let () =
  let cwd = Sys.getcwd () in
  let stdlib = Filename.concat cwd "stdlib" in
  let out = open_out "static_files.ml" in

  Printf.fprintf out "open Protocol\nlet stdlib_cmis = [";
  let dir = stdlib in
  iter_cmi ~f:(fun file ->
    let fullpath = Filename.concat stdlib file in
    let module_name = Filename.basename file |> String.capitalize_ascii |> Filename.remove_extension in
    Printf.fprintf out "{sc_name=%S; sc_content=[%%blob %S]};" module_name fullpath) dir;
    Printf.fprintf out "]\n";

  close_out out

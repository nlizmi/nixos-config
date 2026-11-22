#!/usr/bin/env nu

use std/log

def symlink-home2repo [dirname: string] {
  let repo_dir = "/etc/nixos" | path join $dirname
  let home_dir = $env.HOME | path join $dirname

  if not ($repo_dir | path exists) {
    log error $"In-repository directory '($repo_dir)' doesn't exist."
    exit 1
  }

  log info $"For each file under '($repo_dir)', creating a symlink under '($home_dir)'."

  let files = glob ($repo_dir | path join ** *) | where {|p|
    let ptype = $p | path type;
    $ptype == file or $ptype == symlink
  }
  $files | each {|file|
    let rel_path = $file | str substring (($repo_dir | str length) + 1)..
    let link_name = $home_dir | path join $rel_path

    mkdir ($link_name | path dirname)
    ln -sf $file $link_name

    log info $"Linked '($link_name)' -> '($file)'."
  }
}

def main [] {
  # symlink-home2repo .config
  # symlink-home2repo .icons
}

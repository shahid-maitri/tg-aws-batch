include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "batch_common" {
  path = find_in_parent_folders("_envcommon/batch.hcl")
  expose = true
}

inputs = {
  # Override defaults if needed

  # Example: command override (matches your ClickOps test)
  command = ["sample.txt"]

  # Optional overrides per env
  vcpus  = "1"
  memory = "2048"

  timeout = 3600
}
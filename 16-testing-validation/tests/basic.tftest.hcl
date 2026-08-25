run "defaults_are_valid" {
  command = plan
  variables { environment = "dev" }
  assert {
    condition = output.name == "rg-dev-example"
    error_message = "Expected the environment in the generated name."
  }
}

#!/usr/bin/env zsh
source "${PROMPT_BUILDER:?set PROMPT_BUILDER to a zpm-zsh/prompt-builder checkout}/ci/harness.zsh"

unset AWS_PROFILE AWS_VAULT AWS_REGION AWS_DEFAULT_REGION

load_plugin colors
load_plugin pr-aws

run_hooks
assert_eq '' "$pr_aws" 'hidden without AWS_PROFILE or AWS_VAULT'

AWS_VAULT=vaultprof
run_hooks
assert_match 'vaultprof' "$(plain "$pr_aws")" 'AWS_VAULT is shown'

AWS_PROFILE=prod
run_hooks
assert_match 'prod' "$(plain "$pr_aws")" 'AWS_PROFILE is shown'
assert_eq 0 "$(plain "$pr_aws" | grep -c vaultprof)" 'AWS_PROFILE wins over AWS_VAULT'
assert_eq ' ' "${pr_aws[1]}" 'starts with exactly one space'
assert_eq 0 "$(plain "$pr_aws" | grep -c eu-west)" 'region hidden by default'

AWS_REGION=eu-west-1
AWS_DEFAULT_REGION=us-east-2
run_hooks
assert_eq 0 "$(plain "$pr_aws" | grep -c eu-west)" 'region still hidden with region set'

PR_AWS_SHOW_REGION=1
run_hooks
assert_match 'prod \(eu-west-1\)' "$(plain "$pr_aws")" 'PR_AWS_SHOW_REGION=1 set after load shows AWS_REGION'

unset AWS_REGION
run_hooks
assert_match 'us-east-2' "$(plain "$pr_aws")" 'falls back to AWS_DEFAULT_REGION'

PR_AWS_SYMBOL='%'
run_hooks
assert_match '^ % prod' "$(plain "$pr_aws")" 'a literal % in the symbol is shown'
PR_AWS_SYMBOL=X

unset AWS_PROFILE AWS_VAULT
run_hooks
assert_eq '' "$pr_aws" 'hidden again after unsetting the profile'

harness_finish

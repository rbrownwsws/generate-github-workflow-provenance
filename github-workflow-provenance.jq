{
  "_type": "https://in-toto.io/Statement/v1",
  "subject": [
    {
      "name": $subject_name,
      "digest": {
        "sha256": $subject_sha256
      }
    }
  ],
  "predicateType": "https://slsa.dev/provenance/v1",
  "predicate": {
    "buildDefinition": {
      "buildType": "https://actions.github.io/buildtypes/workflow/v1",
      "externalParameters": {
        "workflow": {
          "ref": $workflow_ref,
          "repository": $workflow_repository,
          "path": $workflow_path
        }
      },
      "internalParameters": {
        "github": {
          "event_name": $github_event_name,
          "repository_id": $github_repository_id,
          "repository_owner_id": $github_repository_owner_id,
          "runner_environment": $github_runner_environment
        }
      },
      "resolvedDependencies": [
        {
          "uri": $resolved_dependencies_uri,
          "digest": {
            "gitCommit": $resolved_dependencies_gitcommit
          }
        }
      ]
    },
    "runDetails": {
      "builder": {
        "id": $run_details_builder_id
      },
      "metadata": {
        "invocationId": $run_details_invocation_id
      }
    }
  }
}

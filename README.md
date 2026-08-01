# rbrownwsws/generate-github-workflow-provenance

Create an unsigned [in-toto statement](https://github.com/in-toto/attestation/blob/main/spec/v1/statement.md)
containing [SLSA Build Provenance](https://slsa.dev/provenance/v1) predicate
with a [Github Actions Workflow](https://github.com/actions/buildtypes/tree/main/workflow/v1) build type.

The generated statement should then be signed with something like [cosign](https://github.com/sigstore/cosign).

> Most people should probably use [actions/attest](https://github.com/actions/attest) instead of this.
>
> This is just for if you want more manual control over the attestation workflow than `actions/attest` will give you.

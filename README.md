# seqera-lab-pipelines

Tiny Nextflow pipelines used for personal interview-practice labs (troubleshooting Seqera Platform runs on AWS Batch).
Not affiliated with Seqera. No real data.

- `main.nf`: one task that allocates `--mb` MiB (default 900) while requesting 512 MB, to produce an out-of-memory kill (exit 137).

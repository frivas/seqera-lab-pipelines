// Toy pipeline for interview-practice lab A6: one task that needs more memory than it requests.
// Allocates params.mb MiB (default 900) inside a task that asks for 512 MB, so AWS Batch kills it (exit 137).
params.mb = 900

process EAT_MEMORY {
    container 'python:3.12-slim'
    cpus 1
    memory '512 MB'

    output:
    stdout

    script:
    """
    python3 -c "x = b'x' * (${params.mb} * 1024 * 1024); print('allocated', len(x) // (1024*1024), 'MiB')"
    """
}

workflow {
    EAT_MEMORY() | view
}
